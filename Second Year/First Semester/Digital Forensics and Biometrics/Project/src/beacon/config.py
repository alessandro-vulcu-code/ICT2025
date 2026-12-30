"""Paths and constants shared by the whole project."""

from pathlib import Path

PROJECT_ROOT = Path(__file__).resolve().parents[2]
KEYBOARD_DIR = PROJECT_ROOT / "BEACON-Keyboard"
HARDWARE_DIR = PROJECT_ROOT / "BEACON-Hardware"
RESULTS_DIR = PROJECT_ROOT / "results"

SEED = 42

# Sessions with no gameplay (only game launcher and desktop), see the dataset card.
NON_GAMEPLAY_SESSIONS = {("P003", "S014"), ("P003", "S015")}

# Key presses held longer than this are flagged (not removed): probably a key
# left pressed while the player was away. Seconds.
SUSPECT_HOLD_S = 30.0
