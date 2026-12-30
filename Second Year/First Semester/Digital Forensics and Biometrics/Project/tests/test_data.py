import pandas as pd
import pytest

from beacon import config
from beacon.data import classify_key, clean_keyboard, load_keyboard, normalize_key

HEADER = (
    "Start Time,Release Time,Key,Elapsed Start Time,Elapsed Release Time,Duration,"
    "Polling Rate,Consecutive Keys,participant_id,session_id\n"
)


def write_csv(root, pid, sid, rows, part=None):
    d = root / f"participant_{pid}" / f"session_{sid}"
    d.mkdir(parents=True, exist_ok=True)
    name = f"keyboard_{pid}_{sid}" + (f"_part{part:02d}" if part else "") + ".csv"
    lines = [
        f"{1000 + s},{1000 + r},{k},{s},{r},{round(r - s, 3)},0.0,{k},{pid},{sid}\n" for s, r, k in rows
    ]
    (d / name).write_text(HEADER + "".join(lines))


@pytest.fixture
def root(tmp_path):
    # rows are written in release order, like the real files: 'a' is pressed first but released last
    write_csv(tmp_path, "P001", "S001", [(2.0, 2.1, "w"), (1.0, 3.0, "a"), (4.0, 4.1, "key.space")])
    write_csv(tmp_path, "P001", "S001", [(0.5, 0.6, "d")], part=2)
    write_csv(tmp_path, "P002", "S001", [(1.0, 1.0, "w"), (2.0, 2.1, "w"), (2.0, 2.2, "w"), (2.0, 2.2, "s")])
    write_csv(tmp_path, "P003", "S014", [(1.0, 1.1, "w")])
    return tmp_path


def test_classify_and_normalize_keys():
    assert classify_key("<letter>") == "masked"
    assert classify_key("key.space") == "special"
    assert classify_key("<96>") == "vk"
    assert classify_key("\x17") == "control"
    assert classify_key("w") == "char"
    assert normalize_key("\x17") == "ctrl+w"
    assert normalize_key("\x1b") == "ctrl_0x1b"
    assert normalize_key("w") == "w"


def test_part02_is_a_separate_segment(root):
    df = load_keyboard(root)
    assert {"P001_S001", "P001_S001_part02"} <= set(df["segment"])
    assert set(df.loc[df.segment == "P001_S001_part02", "session"]) == {"S001"}


def test_rows_sorted_by_press_time_within_segment(root):
    df = load_keyboard(root)
    seg = df[df.segment == "P001_S001"]
    assert list(seg["key"]) == ["a", "w", "key.space"]
    assert seg["t_start"].is_monotonic_increasing


def test_clean_rules(root):
    clean, report = clean_keyboard(load_keyboard(root))
    assert "P003_S014" not in set(clean["segment"])
    assert report.loc["P003_S014", "excluded_non_gameplay"] == 1
    p2 = report.loc["P002_S001"]
    assert p2["dropped_nonpositive_dur"] == 1  # the zero-duration press
    assert p2["dropped_duplicates"] == 1  # same start time and key
    assert p2["n_clean"] == 2  # (2.0, 'w') kept once, plus (2.0, 's')
    assert (clean["dur"] > 0).all()


def test_mislabelled_file_is_rejected(tmp_path):
    write_csv(tmp_path, "P001", "S001", [(1.0, 1.1, "w")])
    f = next(tmp_path.rglob("keyboard_*.csv"))
    f.write_text(f.read_text().replace("P001,S001", "P009,S001"))
    with pytest.raises(ValueError, match="disagree"):
        load_keyboard(tmp_path)


@pytest.mark.skipif(not config.KEYBOARD_DIR.exists(), reason="dataset not downloaded")
def test_real_dataset_shape():
    clean, report = clean_keyboard(load_keyboard())
    assert clean["participant"].nunique() == 28
    assert clean["segment"].nunique() == 77  # 79 files minus the 2 non-gameplay sessions
    assert report["excluded_non_gameplay"].sum() == 2
    assert not clean.duplicated(["segment", "epoch_start", "key"]).any()
