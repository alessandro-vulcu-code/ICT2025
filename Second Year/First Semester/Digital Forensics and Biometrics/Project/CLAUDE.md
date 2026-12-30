# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Stato del progetto

University project (Digital Forensics and Biometrics), project #6 "People identification from gaming patterns". Single student, Python preferred. Deliverables: Python source code + a presentation, before the exam date (see `instructions.txt`). The brief requires some original work and that any outside sources be cited.

`TODO.md` holds the ordered 20-step plan (setup → data loading → EDA → evaluation protocol → models → experiments → delivery). Steps 1–6 are done (setup, loader, cleaning, column checks, EDA, hardware table); mark steps in `TODO.md` as they finish. Follow its dependency order; steps 7–9 (split, balancing, windows) must exist before any model.

## Commands

Use the project virtual environment (`.venv`, package `beacon` installed in editable mode from `src/`). Quote the project path: it contains spaces and an accented letter. Always call pip as `./.venv/bin/python -m pip`: the `.venv/bin/pip` script hard-codes the path where the venv was created.

```bash
./.venv/bin/python -m pip install -r requirements.txt && ./.venv/bin/python -m pip install -e .   # setup
./.venv/bin/python -m pytest -q                                               # all tests
./.venv/bin/python -m pytest tests/test_data.py::test_clean_rules -q          # one test
./.venv/bin/python -m beacon.data                                             # cleaning report -> results/cleaning_report.csv
./.venv/bin/python -m beacon.checks                                           # column checks -> results/checks.txt
./.venv/bin/python -m beacon.hardware                                         # hardware tables -> results/hardware_*.csv
./.venv/bin/python -m beacon.eda                                              # EDA tables -> results/eda_*.csv, figures -> results/figures/
```

If the project folder is moved, the editable install still points to the old `src/` and imports fail with `No module named 'beacon'`: rerun `./.venv/bin/python -m pip install -e .` (or recreate `.venv`).

The user writes the code into files themselves: when asked, propose code in chat (fully commented) instead of editing files under `src/` or `tests/`. Documentation files (`CLAUDE.md`, `TODO.md`, `.gitignore`) may be edited directly when asked.

## Code layout (`src/beacon/`)

- `config.py`: paths, `SEED`, the non-gameplay session list, the suspect-hold threshold. Single source of constants.
- `data.py`: `load_keyboard()` returns one row per key press for all 79 files (column names are renamed from the CSV: `t_start`, `t_release`, `dur`, `logger_interval`, `held`, plus derived `segment`, `key_class`, `key_norm`); `clean_keyboard()` returns `(clean_df, per-segment report)`. Everything downstream (windows, features, splits) should group by `segment`, never by `session`, because P006/S001 has two segments.
- `checks.py`: empirical checks on undocumented columns; its findings are summarised under "Data pitfalls".
- `hardware.py`: `load_hardware()` returns one row per session with a `config_id` per distinct configuration (`CONFIG_COLUMNS`); `participant_hardware()` flags participants whose hardware nobody else used; `attach_hardware()` joins hardware onto any table with `participant`, `session`, `segment`.
- `eda.py`: `add_down_down()` adds `dd` (seconds since the previous key-down in the segment, recomputed from `t_start`); summary tables per segment/participant, top keys, and four figures for the slides.

## Version control

The git repository root is `ICT2025/`, several levels above this folder; this project is one subfolder of it. The project `.gitignore` excludes the dataset, the PDF, `results/`, `.venv/` and caches. Never commit or push dataset files.

The user writes in Italian. Chat replies in Italian; code, identifiers and comments in English.

## Data (not in version control, never redistribute)

BEACON dataset (`beacon-gui/BEACON-Dataset` on Hugging Face, release 2.2.0, gated, CC BY-NC 4.0, non-commercial research only). Two separate downloads, same commit `b6d2915...`:

- `BEACON-Keyboard/participant_PXXX/session_SYYY/keyboard_PXXX_SYYY.csv`: 79 files, 28 participants. Columns: `Start Time`, `Release Time` (Unix epoch), `Key`, `Elapsed Start Time`, `Elapsed Release Time` (seconds, session-relative), `Duration` (dwell time), `Polling Rate`, `Consecutive Keys`, `participant_id`, `session_id`.
- `BEACON-Hardware/participant_PXXX/session_SYYY/hardware_info_PXXX_SYYY.json`: 78 files. Keys: `OS`, `OS_Version`, `OS_Release`, `Architecture`, `Processor`, `RAM`, `Machine`, `Monitors` (list), `Target_I/O_Devices` (dict of Keyboard/Mouse/Monitor/Speaker/Bluetooth), `participant_id`, `session_id`. Join to the keyboard data on `participant_id` + `session_id`.

Only the keyboard and hardware modalities are used (the professor's allowed sources are mouse, keyboard HID + hardware metadata, or network traffic). Mouse and PCAP files were not downloaded.

Re-download hardware files with:

```bash
hf download beacon-gui/BEACON-Dataset --repo-type dataset --include "*hardware_info_*.json" --local-dir BEACON-Hardware
```

`hf` is installed and already logged in. Keep the data out of any public repository; only code may be public.

### Data pitfalls

- **P006/S001 has `_part02` files** (two recordings, 19 March and 14 April 2025). Their `Elapsed` clocks both start at 0, so process the two parts as separate segments. Never window across them.
- **Masked text**: typing outside play is replaced by `<letter>`, `<digit>`, `<symbol>` in `Key` and `Consecutive Keys` (about 7% of character presses; timings are kept). 72 of 79 CSVs contain these tokens. Keep them as their own category.
- **P003/S014 and P003/S015 have no gameplay** (launcher and desktop only). Exclude them.
- **Files are written in release order**, not press order: `Elapsed Start Time` is not monotonic in the raw CSV. `load_keyboard` re-sorts by press time per segment.
- **`Polling Rate` is an interval, not a hardware frequency** (checked in `beacon.checks`): it equals the time since the previous key-down in about 80% of presses; the rest deviate (logger event ordering), and the first press of a file is 0. No hardware JSON has a polling field. It is loaded as `logger_interval`; prefer recomputing down-down times from `t_start`.
- **`Consecutive Keys` is unreliable** (loaded as `held`): an unordered set of keys the logger thinks are held, with stale entries (`<symbol>`, Ctrl characters left over). Its size matches the real number of keys down only 33% of the time. Do not use it; recompute rollover/overlap from press and release timestamps.
- **Key values**: besides `key.*` names and single characters there are control characters (a letter pressed with Ctrl held, normalized to `ctrl+<letter>`) and numeric virtual-key codes like `<96>`. About 0.2% of presses (1176) are held over 30 s (flagged `suspect_hold`, not removed).
- **Heavy class imbalance**: P003 has about 344k rows over 19 sessions, P014 has about 253 rows, and 13 participants have a single session.
- **Hardware can be a shortcut, but a weak one**: the 78 JSONs hold only 16 distinct configurations (processor, RAM, monitor, keyboard and mouse names). Two lab setups are shared by 11 and 14 participants; only 4 participants use hardware found nowhere else. Hardware features stay out of the main experiment and appear only in the dedicated "keyboard only vs keyboard + hardware" comparison, where a small gain is expected. Mouse DPI and polling rate were not recorded. A third configuration (same CPU, RAM and monitor as the lab desktops, different device names) is used only by P003, in 13 of its 19 sessions, so hardware identifies P003 for most of its data: look at per-participant effects in the hardware experiment, not just the mean.
- **P006/S001 `_part02` has no hardware JSON** (paper, Table 2 note: it was never written). The single JSON describes the first recording, so `attach_hardware` sets the hardware columns of `_part` segments to NaN. Exclude that segment from the hardware experiment.
- **Masked text is uneven across people**: P024 (36%) and P008 (21%) have a large share of masked presses. A model could learn chat typing rather than gameplay; check this when analysing errors.

## Reference paper (arXiv 2605.10867, PDF in the project root)

Baselines to compare against, 28-class closed-set identification (chance 3.6%): keyboard only best 36.2% accuracy / 11.5% EER (TMWF, 45 s window); mouse only 63.2%; mouse + keyboard 70.8% / 4.3% EER (Var-CNN, 60 s). They use windows of 10/30/45/60 s, a chronological 80/10/10 split, a single run and no error bars, and no per-session split, so their numbers are not directly comparable to ours. Their keyboard features (hold_mean/std, iki_mean/std with iki = next press minus previous release, tap_ratio < 50 ms, WASD and ability-key (q/e/r/f/x/c/z) counts and rates) are the starting point for the hand-crafted set. They exclude dwell outside 0–5000 ms. Setup: most sessions on two lab desktops, a minority on participants' home PCs.

## Decisions already made (keep consistent)

- **Split by session**, not by window: windows from the same session are near-duplicates and would inflate accuracy. For participants with one session, use a temporal split (first 70% train, last 30% test) with a gap between them.
- **Balancing**: sample the same number of windows per participant. Report macro-F1 and balanced accuracy, plus top-k. State who is dropped for lack of data.
- **Original contribution**: compare hand-crafted features (dwell, flight times, key frequencies, digraphs) with spectral representations (FFT or spectrograms) under the same protocol. All models share the same splits and seeds. Extra experiments: hardware shortcut, window-length ablation. Open-set verification (FAR/FRR/EER) is optional.
- **Citations to keep in the README and slides**: Singh et al. 2026, BEACON dataset (Zenodo, DOI 10.5281/zenodo.20034625); BEACON-Logger (Zenodo, DOI 10.5281/zenodo.20062628); arXiv 2605.10867; plus any keystroke-dynamics literature used.

## Environment

Linux, zsh. `.venv` is built on the miniconda Python 3.13 (`/opt/miniconda3`). Quote globs in shell commands (zsh errors on unmatched patterns), and quote the project path, which contains spaces and an accented letter.
