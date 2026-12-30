"""Loading and cleaning of the BEACON keyboard CSVs.

A *segment* is the unit that must never be mixed when windowing: one CSV file.
It is normally one session, but P006/S001 has a second recording (``_part02``)
whose ``Elapsed`` clock restarts from 0, so it is a separate segment.

Usage::

    python -m beacon.data          # prints the cleaning report, writes results/cleaning_report.csv
"""

from __future__ import annotations

import re
from pathlib import Path

import pandas as pd

from beacon import config

_FILE_RE = re.compile(r"^keyboard_(P\d+)_(S\d+)(?:_part(\d+))?\.csv$")
_MASKS = {"<letter>", "<digit>", "<symbol>"}
_VK_RE = re.compile(r"^<\d+>$")

# Source column -> name used in the code.
_RENAME = {
    "Start Time": "epoch_start",
    "Release Time": "epoch_release",
    "Key": "key",
    "Elapsed Start Time": "t_start",
    "Elapsed Release Time": "t_release",
    "Duration": "dur",
    "Polling Rate": "logger_interval",  # see beacon.polling_rate: time since the previous key-down
    "Consecutive Keys": "held",
}


def classify_key(key: str) -> str:
    """Coarse family of a ``Key`` value.

    ``masked``: text typed outside play (``<letter>``, ``<digit>``, ``<symbol>``).
    ``special``: named keys (``key.space``, ``key.shift`` ...).
    ``vk``: numeric virtual-key codes such as ``<96>``.
    ``control``: control characters, i.e. a letter pressed while Ctrl is held.
    ``char``: any other single character.
    """
    if key in _MASKS:
        return "masked"
    if key.startswith("key."):
        return "special"
    if _VK_RE.match(key):
        return "vk"
    if len(key) == 1 and ord(key) < 32:
        return "control"
    if len(key) == 1:
        return "char"
    return "other"


def normalize_key(key: str) -> str:
    """Readable key name: control characters become ``ctrl+<letter>``."""
    if len(key) == 1 and ord(key) < 32:
        code = ord(key)
        return f"ctrl+{chr(code + 96)}" if 1 <= code <= 26 else f"ctrl_0x{code:02x}"
    return key


def discover_files(root: Path = config.KEYBOARD_DIR) -> list[Path]:
    """All keyboard CSVs under ``root``, sorted. Ignores the Hugging Face ``.cache``."""
    files = sorted(Path(root).glob("participant_*/session_*/keyboard_*.csv"))
    if not files:
        raise FileNotFoundError(f"no keyboard CSV found under {root}")
    return files


def _read_one(path: Path) -> pd.DataFrame:
    m = _FILE_RE.match(path.name)
    if m is None:
        raise ValueError(f"unexpected file name: {path.name}")
    participant, session, part = m.group(1), m.group(2), m.group(3)
    df = pd.read_csv(path, dtype={"Key": str, "Consecutive Keys": str}, keep_default_na=False)

    # Guard against mislabelled files (release 2.1.0 fixed some): name must match content.
    ids = set(zip(df["participant_id"], df["session_id"]))
    if ids and ids != {(participant, session)}:
        raise ValueError(f"{path.name}: participant/session columns disagree with the file name: {ids}")

    df = df.rename(columns=_RENAME).drop(columns=["participant_id", "session_id"])
    df.insert(0, "participant", participant)
    df.insert(1, "session", session)
    df.insert(2, "segment", f"{participant}_{session}" + (f"_part{part}" if part else ""))
    return df


def load_keyboard(root: Path = config.KEYBOARD_DIR) -> pd.DataFrame:
    """Read every keyboard CSV into one DataFrame, one row per key press.

    The files are written in *release* order, so rows are re-sorted by press
    time within each segment. Nothing is removed here; see :func:`clean_keyboard`.
    """
    df = pd.concat([_read_one(p) for p in discover_files(root)], ignore_index=True)
    df["key_class"] = df["key"].map(classify_key).astype("category")
    df["key_norm"] = df["key"].map(normalize_key)
    return df.sort_values(["segment", "t_start"], kind="stable").reset_index(drop=True)


def clean_keyboard(df: pd.DataFrame) -> tuple[pd.DataFrame, pd.DataFrame]:
    """Apply the cleaning rules and return ``(clean_df, report)``.

    Rules:
      1. drop sessions without gameplay (``config.NON_GAMEPLAY_SESSIONS``);
      2. drop presses with ``dur <= 0`` (not physically possible, below the 1 ms logging resolution);
      3. drop exact duplicates (same segment, press timestamp and key);
      4. flag, but keep, presses held longer than ``config.SUSPECT_HOLD_S``.

    ``report`` has one row per segment with the counts of what each rule did.
    """
    nongame = df[["participant", "session"]].apply(tuple, axis=1).isin(config.NON_GAMEPLAY_SESSIONS)
    kept = df[~nongame]

    nonpos = kept["dur"] <= 0
    kept = kept[~nonpos]
    dup = kept.duplicated(["segment", "epoch_start", "key"])
    kept = kept[~dup].copy()
    kept["suspect_hold"] = kept["dur"] > config.SUSPECT_HOLD_S

    g = df.groupby("segment", sort=True)
    report = pd.DataFrame({"n_raw": g.size(), "excluded_non_gameplay": nongame.groupby(df["segment"]).any()})
    report["dropped_nonpositive_dur"] = nonpos.groupby(df.loc[nonpos.index, "segment"]).sum()
    report["dropped_duplicates"] = dup.groupby(df.loc[dup.index, "segment"]).sum()
    report["n_clean"] = kept.groupby("segment").size()
    report["n_suspect_hold"] = kept.groupby("segment")["suspect_hold"].sum()
    report["span_s"] = g["t_release"].max() - g["t_start"].min()
    report = report.fillna(0).astype({c: int for c in report.columns if c != "span_s"})
    report.loc[report["excluded_non_gameplay"] > 0, ["dropped_nonpositive_dur", "dropped_duplicates"]] = 0
    return kept.reset_index(drop=True), report


def main() -> None:
    raw = load_keyboard()
    clean, report = clean_keyboard(raw)
    config.RESULTS_DIR.mkdir(exist_ok=True)
    report.to_csv(config.RESULTS_DIR / "cleaning_report.csv")
    with pd.option_context("display.width", 200, "display.max_rows", 200):
        print(report.to_string())
    print(
        f"\nraw rows: {len(raw)}  clean rows: {len(clean)}  "
        f"segments: {clean['segment'].nunique()}  participants: {clean['participant'].nunique()}"
    )
    print("key families (clean):", clean["key_class"].value_counts().to_dict())


if __name__ == "__main__":
    main()
