# Homework 3 – Call admission control

The simulator combines Homework 1's empirical Zoom source, Homework 2's composite
token bucket and leaky bucket, and a shared packet-level FIFO. The source and
shaper modules are byte-for-byte copies from Homework 2. The included training
CSV matches the one used in Homework 1.

## Reproduce the experiments

Use Python 3.10 or later. No compilation is required for the simulator. Run the
commands from this directory. On Windows, use `py -3` if `python` is unavailable.

```bash
python -m pip install -r requirements.txt
python -m unittest -v test_hw3
python experiments.py
```

`experiments.py` reads `config.json`, calibrates the model in six runs, and
validates it in eight replications. It writes results and plots to `analysis/`.
Use `--config PATH` and `--output DIR` to try a different configuration while
keeping the submitted results. Set the link rate in `capacity_bytes_per_s`
and the physical waiting storage in `buffer_bytes`. The assignment introduces
this capacity as $B_q$ and later refers to it as $B_L$. Both refer to the
bottleneck's physical waiting buffer. Rates are in bytes per second. Packet
lengths, queue capacities and bucket size are in bytes.

```bash
python experiments.py --dimension-only
python experiments.py --policy P3 --calls 5 --seed 33200 --trace packets.csv
```

`--dimension-only` reports the analytical limits and calibration descriptors.
The second command submits five call requests in sequence, applies P3 with the
configured 1% target, and measures link performance. Use `--policy P1` or
`--policy P2` for the deterministic policies.

`--epsilon` changes the P3 target and `--sync` gives every call the same
source sequence and phase. The trace contains the call ID, original source
packet ID and generation time, packet length, final disposition and event
times. Shaper drops carry the original reason codes. Link drops have
`link_overflow`. The test sweep deliberately forces some populations above
the analytical limits to measure their performance.

## Report and numerical results

The four-page report is [report.pdf](output/pdf/report.pdf). Its source,
`report.tex`, uses the LaTeX homework template from Homework 1. To rebuild the
report, use pdfLaTeX with English Babel, the standard Times fonts and the
packages listed in `report.tex`. Run these commands after generating the plots.

```bash
pdflatex -interaction=nonstopmode -halt-on-error -output-directory=output/pdf report.tex
pdflatex -interaction=nonstopmode -halt-on-error -output-directory=output/pdf report.tex
```

| File | Contents |
| --- | --- |
| `cac.py` | Peak-rate, token-bucket and buffered statistical admission |
| `link.py` | Work-conserving FIFO, tail drop, service and time-weighted queue measurements |
| `analysis/dimensioning.csv` | Admission limits versus queue capacity for all policies and outage targets |
| `analysis/replications.csv` | Independent and synchronized scenarios, one row per replication |
| `analysis/results.json` | Run settings, descriptors, analytical scores and run-level statistics with 95% confidence half-widths |
| `analysis/queue_ccdf.csv` | Time-weighted CCDFs for finite and virtual infinite queues |
| `analysis/delay_cdf.csv` | Pooled bottleneck delay CDFs for packets delivered by the finite link |

Calibration uses base seeds 33000–33005 with 60 s warm-up and 1,800 s measured
per run. Validation uses base seeds 33100–33107 with 60 s warm-up and 600 s
measured per run. Each call uses a NumPy seed sequence keyed by base seed and
call ID for its phase and a separate child sequence for cycle draws.
The synchronized stress run replays call 1's phase and shaped trace for every
call in each replication. Link loss is measured among packets that pass the
shaper and reach the bottleneck during the measurement interval. Delay includes
those arrivals that complete service, even after the interval. Utilization and
queue occupancy are measured only during the interval.
