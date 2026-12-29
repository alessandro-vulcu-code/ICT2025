# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

This folder holds the Network Modeling course (lecture notes and three homeworks) inside the larger
`ICT2025` notes repo. Repo-wide conventions (Markdown, LaTeX math, Obsidian callouts and embeds, git)
are in `../../../AGENTS.md`.

## Lecture notes

Each `Lesson N/` folder gathers the sources for one lecture: handwritten iPad notes (`Lesson N.pdf`),
transcripts (`*.transcript.txt`, several parts per lecture day), Moodle slides or book chapters, the
integrated note `N. <Topic> - Integrated notes.md`, and `Pics/`.

To write or revise an integrated note, follow `.agents/skills/rewrite-network-modeling-notes/SKILL.md`.
It is not registered as a Claude Code skill, so read the file. Its main rules:

- The handwritten notes fix section titles, order and notation. The lecturer (transcripts), then
  Moodle, fill the gaps.
- Every diagram in the original must survive as a redraw or a legible crop. Several lessons keep that
  inventory in `Pics/visual-inventory.md`.
- Transcripts are speech-recognition output: check them against the handwriting and formulas, and never
  invent values or claims attributed to the lecturer.

## Homeworks

The three assignments form one pipeline on the same Zoom video traffic:

1. `Homework 1`: fit an empirical batch-renewal source model to a capture (`zoom.pcapng`).
   `analysis/analyze_zoom.py` needs `tshark`.
2. `Homework 2`: feed that source (`source.py`) through a token bucket followed by a leaky bucket
   (`shaper.py`) and search for a configuration that meets the QoS budgets.
3. `Homework 3`: multiplex several shaped calls into a shared FIFO (`link.py`) and apply call
   admission control (`cac.py`, driven by `experiments.py` and `config.json`).

Each homework is self-contained so it can be submitted as a zip. `source.py`, `shaper.py` and the
training CSV in `data/` are byte-for-byte copies across folders: do not replace them with cross-folder
imports, and ask before letting the copies diverge, since `Homework 3/README.md` states that they match.

### Commands

Python 3.10+. Run from inside the homework folder; dependencies are in its `requirements.txt`.

```bash
# Homework 2
python -m unittest -v test_shaper.py
python experiments.py                              # rewrites analysis/ and the trace files
python build_report.py --source report-vulcu.tex   # needs pdflatex

# Homework 3
python -m unittest -v test_hw3
python experiments.py                              # rewrites analysis/
python experiments.py --dimension-only
pdflatex -interaction=nonstopmode -halt-on-error -output-directory=output/pdf report.tex   # run twice

# Single test
python -m unittest test_hw3.<TestClass>.<test_method>
```

- Always pass `--source` to `build_report.py`. Without it, the script regenerates the legacy
  `report.tex` from an embedded template and overwrites the file.
- With `--source`, it also copies the PDF over `report.pdf` and `output/pdf/report.pdf`.
- The reports quote numbers from `analysis/results.json`. After changing an experiment or a selection
  rule, check the report text and tables too. `experiments.py --output DIR` in Homework 3 keeps the
  submitted results intact.
- Rates are in **bytes/s** and sizes in bytes.

## Other

- `Peer Review/` holds other students' submissions under review. It is not part of the homework code.
- `../transcribe_lecture_live.py` records system audio into a transcript (usage in
  `../transcribe_lecture_live.md`).
