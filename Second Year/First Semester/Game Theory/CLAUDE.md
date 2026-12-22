# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

This folder holds Game Theory course notes (IN2898) inside the larger `ICT2025` notes repo. The repo-wide
conventions (Markdown style, LaTeX math, Obsidian callouts and embeds, git workflow) live in
`../../../AGENTS.md`. Follow them here and don't duplicate them.

## Layout

The course is split into three units, each in a numbered folder: `1. Static games/`,
`2. Dynamic games/` and `3. Bayesian Games/`. Each unit contains:

- `Lesson N - <Topic>/` folders. Each one holds:
  - the lesson note `N. <Topic>.md`,
  - the professor's slide deck `GthYYXX.pdf` (for example `Gth2010.pdf`),
  - lecture transcripts `*Lecture N STEM[-01|-02].transcript.txt`. The `-01`/`-02` suffixes are later
    chunks of the same lecture, not different lectures.
  - `Pics/` with figures cropped from the slides, named `gthYYXX-pNN-<slug>.png` (deck + page + description).
- `Exam guide - <Unit>.md`: the unit's exam guide. Part I covers theory with worked examples, ordered by
  section (§1, §2, …). A later part is a quick-reference sheet for looking up methods during the exam
  (three exercises in 75 minutes).
- `N. <Unit> - Handbook exercises.pdf`: exercises taken from the handbook PDF in the course root.

The course root also has the reference PDFs (`GameTheory_2020.pdf`, the handbook, `notes.pdf`).

Some names are out of step with their lessons. Lessons 11 and 12 both contain `9. Dynamic games.md`, and
`1. Static games/README.md` (an Italian study index) links to old `Lesson 1/` and `Lesson 2/` paths. Check
the actual file names before you link to a note.

## How lesson notes are written

The notes are built from three sources: the slide deck, the transcripts and the handbook. Look at
`13. Minimax and Stackelberg equilibrium.md` for a representative note. The pattern is:

- It opens with a `## Prerequisites you need` section that recalls earlier concepts in plain language.
- Each section is tied to its source pages with an italic line such as `*Gth2010.pdf, pp. 3–10.*`.
  Examples are labelled the same way, e.g. **Lecture example (Gth2010.pdf, p. 8).**
- Definitions go in `> [!info] Definition — <Term>` callouts. Each one gives an intuitive explanation first,
  then the formula.
- Payoff matrices are Markdown tables with `(row, column)` payoff pairs, e.g. `| A \ B | $L$ | … |`.
- Every symbol is defined the first time it appears. Worked solutions are numbered steps.
- Figures are embedded from the lesson's `Pics/` folder with an italic caption that names the source
  deck and page.

The notes are in English. `README.md` and the formulario are in Italian.

## LaTeX

`Latex/Static Games/` holds two documents:

- `Static Games.tex`: the static-games exam guide typeset as a `book`, with figures in `figures/`. It
  has its own `\guideexample` and `\guidemargin` macros. Compile it with `latexmk -pdf "Static Games.tex"`.
- `Formulario Static Games.tex`: a dense Italian formula sheet (multicol + TikZ). Compile it with the same
  command, or with xelatex as configured in the repo's `.vscode`.

Rebuild the PDF after you edit a `.tex`. Both PDFs are committed to the repo.

## Lecture transcription

`transcribe_lecture_live.py` records system audio through PulseAudio or pipewire-pulse and transcribes it
live with faster-whisper. It needs `faster-whisper`, `huggingface-hub`, `tqdm`, `numpy`, `ffmpeg` and
`pactl`.

```bash
python transcribe_lecture_live.py --list-sources
python transcribe_lecture_live.py -o "Lecture N.transcript.txt" -m base.en --device auto
```

The script never overwrites an existing output file. CUDA 12 wheels can be installed next to the script in
`.transcribe-cuda/` (see `configure_cuda_libraries`).
