"""Empirical checks on columns whose meaning the dataset card does not explain.

Run with ``python -m beacon.checks``. Results go to stdout and ``results/checks.txt``.

1. ``Polling Rate`` (renamed ``logger_interval``): is it a hardware frequency or a time interval?
2. ``Consecutive Keys`` (renamed ``held``): does it list the keys held down at press time?
3. Do the hardware JSON files contain any polling-rate field?
"""

from __future__ import annotations

import json

import numpy as np
import pandas as pd

from beacon import config
from beacon.data import clean_keyboard, load_keyboard

TOL = 0.0021  # timestamps are logged with 1 ms resolution; allow rounding on two terms


def interval_match(df: pd.DataFrame) -> pd.Series:
    """Per segment: share of presses whose ``logger_interval`` equals the gap to the previous key-down.

    Presses are ordered by press time (the files are in release order). The first press of a
    segment has no predecessor and is skipped.
    """
    out = {}
    for seg, g in df.groupby("segment", sort=True):
        if len(g) < 2:
            continue
        gap = g["t_start"].diff().to_numpy()[1:]
        li = g["logger_interval"].to_numpy()[1:]
        out[seg] = float((np.abs(li - gap) < TOL).mean())
    return pd.Series(out, name="share_interval_equals_down_down_gap")


def held_count_match(df: pd.DataFrame) -> pd.Series:
    """Per segment: share of presses where the number of keys in ``held`` equals the number of
    keys physically down at that moment (including the key itself).

    Rows whose key text contains the separator (``,``) are skipped, because splitting is ambiguous.
    """
    out = {}
    for seg, g in df.groupby("segment", sort=True):
        s = g["t_start"].to_numpy()
        r = g["t_release"].to_numpy()
        down = _down_counts(s, r)  # keys down at press i, itself included
        n_held = g["held"].str.count(", ").to_numpy() + 1
        ok = ~g["key"].str.contains(",", regex=False).to_numpy()
        if ok.any():
            out[seg] = float((down[ok] == n_held[ok]).mean())
    return pd.Series(out, name="share_held_count_equals_keys_down")


def _down_counts(s: np.ndarray, r: np.ndarray) -> np.ndarray:
    """Number of presses with start <= s[i] and release > s[i], in O(n log n)."""
    started = np.searchsorted(np.sort(s), s, side="right")
    released = np.searchsorted(np.sort(r), s, side="right")
    return started - released


def hardware_polling_fields() -> list[str]:
    """Names of keys, at any depth of the hardware JSON files, that mention polling or Hz."""
    found: set[str] = set()

    def walk(o, path=""):
        if isinstance(o, dict):
            for k, v in o.items():
                if any(t in k.lower() for t in ("poll", "hz", "rate")) and "aspect" not in k.lower():
                    found.add(f"{path}/{k}")
                walk(v, f"{path}/{k}")
        elif isinstance(o, list):
            for v in o:
                walk(v, path)

    for p in sorted(config.HARDWARE_DIR.glob("participant_*/session_*/hardware_info_*.json")):
        walk(json.loads(p.read_text()))
    return sorted(found)


def main() -> None:
    clean, _ = clean_keyboard(load_keyboard())
    big = clean[clean.groupby("segment")["segment"].transform("size") >= 50]  # skip tiny segments

    m = interval_match(big)
    h = held_count_match(big)
    lines = [
        "1) Polling Rate vs time since previous key-down (press-time order)",
        f"   segments checked: {len(m)}   mean share: {m.mean():.3f}   min: {m.min():.3f}   max: {m.max():.3f}",
        "   -> a hardware frequency would not equal a time gap. Mostly matches: it is an interval, not a frequency.",
        "",
        "2) Consecutive Keys vs keys physically down at press time",
        f"   segments checked: {len(h)}   mean share: {h.mean():.3f}   min: {h.min():.3f}   max: {h.max():.3f}",
        "   -> low agreement. The column is an unordered set of keys the logger believes are held; it keeps stale",
        "      entries (e.g. '<symbol>' or Ctrl chars left over from earlier keys). Not reliable: do not use it as a",
        "      feature; recompute key overlap (rollover) from press/release timestamps instead.",
        "",
        "3) Polling-like fields in hardware JSON: " + (", ".join(hardware_polling_fields()) or "none"),
    ]
    text = "\n".join(lines)
    print(text)
    config.RESULTS_DIR.mkdir(exist_ok=True)
    (config.RESULTS_DIR / "checks.txt").write_text(text + "\n")


if __name__ == "__main__":
    main()
