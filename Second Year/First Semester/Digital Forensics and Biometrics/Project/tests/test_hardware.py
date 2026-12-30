import pandas as pd

from beacon.hardware import attach_hardware


def test_part_segment_gets_unknown_hardware():
    # one hardware row for P006/S001, two keyboard segments of that session
    hw = pd.DataFrame({"participant": ["P006"], "session": ["S001"], "config_id": [15]})
    kb = pd.DataFrame(
        {
            "participant": ["P006", "P006"],
            "session": ["S001", "S001"],
            "segment": ["P006_S001", "P006_S001_part02"],
        }
    )
    out = attach_hardware(kb, hw).set_index("segment")
    assert out.loc["P006_S001", "config_id"] == 15  # first recording keeps its hardware
    assert pd.isna(out.loc["P006_S001_part02", "config_id"])  # second recording: unknown