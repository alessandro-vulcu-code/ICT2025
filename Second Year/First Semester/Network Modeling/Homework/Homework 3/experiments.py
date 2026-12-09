"""Reproduce the CAC experiments or run one admission-controlled call population."""
import argparse
import csv
from dataclasses import dataclass
import heapq
import json
import math
from pathlib import Path

import numpy as np
from scipy.stats import t as student_t

from cac import AdmissionControl, BufferedBound, Policy
import link
import shaper
import source

ROOT = Path(__file__).resolve().parent


@dataclass
class Call:
    source_packets: list
    shaped: shaper.Result


def make_call(cycles, config, seed, stop):
    rng = np.random.default_rng(seed)
    phase = rng.uniform(0, config["source"]["phase_max_seconds"])
    packets = source.generate(
        cycles, stop - phase, seed.spawn(1)[0], config["source"]["simultaneous_batch"]
    )
    shifted = [(pid, at + phase, size) for pid, at, size in packets]
    return Call(shifted, shaper.simulate(shifted, shaper.Config(**config["shaper"])))


def stream(call_id, call):
    for pid, at, size in call.shaped.output:
        yield at, call_id, pid, size


def multiplex(calls):
    return heapq.merge(*(stream(i, call) for i, call in enumerate(calls, 1)))


def measurement(block):
    start = block["warmup_seconds"]
    return start, start + block["measurement_seconds"]


def calibrate(cycles, config):
    block = config["calibration"]
    start, stop = measurement(block)
    slot = config["cac"]["slot_seconds"]
    if not math.isfinite(slot) or slot <= 0:
        raise ValueError("Slot duration must be finite and positive")
    nslots = round((stop - start) / slot)
    if nslots < 6 or not np.isclose(nslots * slot, stop - start, rtol=0, atol=1e-8):
        raise ValueError("The calibration interval must consist of complete positive slots")
    capacity = config["link"]["capacity_bytes_per_s"]
    peak = config["shaper"]["mu"]
    amounts, counts, descriptors = [], [], []
    for replication in range(block["replications"]):
        seed = block["seed"] + replication
        call = make_call(cycles, config, np.random.SeedSequence([seed, 1]), stop)
        output = np.asarray(call.shaped.output)
        ends, sizes = output[:, 1], output[:, 2]
        selected = (ends >= start) & (ends < stop)
        slots = np.minimum(np.floor((ends[selected] - start) / slot).astype(int), nslots - 1)
        amounts.append(np.bincount(slots, weights=sizes[selected], minlength=nslots))
        counts.append(np.bincount(slots, minlength=nslots))
        # Count wire bytes, including partial LBF service at measurement/bin edges.
        edges = np.linspace(start, stop, nslots + 1)
        starts = ends - sizes / peak
        index = np.searchsorted(ends, edges, side="right")
        cumulative = np.r_[0, np.cumsum(sizes)]
        next_packet = np.minimum(index, len(ends) - 1)
        wire = cumulative[index] + np.where(
            index < len(ends), np.maximum(0, edges - starts[next_packet]) * peak, 0
        )
        descriptors.append({
            "seed": seed,
            "offered_link_rate_bytes_per_s": float(amounts[-1].sum() / (stop - start)),
            "peak_wire_bin_bytes_per_s": float(np.diff(wire).max() / slot),
            "peak_completion_bin_bytes_per_s": float(amounts[-1].max() / slot),
            "lag1_byte_correlation": float(np.corrcoef(amounts[-1][1:], amounts[-1][:-1])[0, 1]),
            "lag4_byte_correlation": float(np.corrcoef(amounts[-1][4:], amounts[-1][:-4])[0, 1]),
        })
    return BufferedBound(np.concatenate(amounts), np.concatenate(counts), slot, capacity), descriptors


def queue_ccdf(result, grid, duration):
    sizes = np.array(sorted(result.occupancy_seconds))
    weights = np.array([result.occupancy_seconds[size] for size in sizes])
    tail = np.r_[np.cumsum(weights[::-1])[::-1], 0]
    return tail[np.searchsorted(sizes, grid, side="right")] / duration


def run_scenario(calls, capacity, buffer, start, stop, q_grid, delay_grid, virtual=False):
    finite = link.simulate(multiplex(calls), capacity, buffer, start, stop)
    duration = stop - start
    delays = np.sort(np.asarray(finite.delays) * 1000)
    metrics = {
        "utilization": finite.busy_seconds / duration,
        "loss": finite.dropped / finite.offered,
        "offered_packets": finite.offered,
        "lost_packets": finite.dropped,
        "peak_waiting_bytes": finite.max_waiting,
    }
    for q in (50, 95, 99):
        metrics[f"p{q}_ms"] = float(np.percentile(delays, q))
    curves = {
        "finite_queue": queue_ccdf(finite, q_grid, duration),
        "delay_counts": np.searchsorted(delays, delay_grid, side="right"),
        "delivered": len(delays),
    }
    if virtual:
        infinite = link.simulate(multiplex(calls), capacity, None, start, stop)
        metrics["virtual_tail_at_buffer"] = float(queue_ccdf(infinite, [buffer], duration)[0])
        curves["virtual_queue"] = queue_ccdf(infinite, q_grid, duration)
    return metrics, curves


def mean_ci(values):
    values = np.asarray(values, dtype=float)
    mean = values.mean()
    half_width = student_t.ppf(0.975, len(values) - 1) * values.std(ddof=1) / np.sqrt(len(values))
    return {"mean": float(mean), "half_width_95": float(half_width)}


def write_csv(path, rows):
    with path.open("w", newline="") as out:
        writer = csv.DictWriter(out, fieldnames=list(rows[0]))
        writer.writeheader()
        writer.writerows(rows)


def run_experiments(cycles, config, rule, descriptors, out):
    out.mkdir(parents=True, exist_ok=True)
    capacity, buffer = rule.capacity, rule.buffer
    cac = config["cac"]
    main = cac["main_epsilon"]
    levels = cac["epsilons"]
    sweep = cac["buffer_sweep_bytes"]
    buffers = sorted(set(range(sweep["start"], sweep["stop"] + 1, sweep["step"])) | {buffer})
    comparisons = []
    margins = {}
    for q in buffers:
        candidate = AdmissionControl(capacity, q, rule.peak, rule.rho, rule.burst, rule.statistical)
        row = {"buffer_bytes": q, "P1": candidate.maximum(Policy.PEAK, main),
               "P2": candidate.maximum(Policy.TOKEN_BUCKET, main)}
        row.update({f"P3_{eps:g}": candidate.maximum(Policy.STATISTICAL, eps) for eps in levels})
        comparisons.append(row)
        if q == buffer:
            margins = row
    write_csv(out / "dimensioning.csv", comparisons)
    populations = sorted({n + offset for key, n in margins.items()
                          if key != "buffer_bytes" for offset in (-1, 0, 1) if n + offset >= 0})
    stress = sorted({margins[key] for key in ("P1", "P2", f"P3_{main:g}")})
    block = config["validation"]
    start, stop = measurement(block)
    q_grid = np.unique(np.r_[np.linspace(0, 1.65 * buffer + 1, 241), buffer])
    delay_grid = np.unique(np.r_[0, np.geomspace(0.01, max(100, 1500 * buffer / capacity), 400)])
    replicate_rows, curves = [], {}
    for rep in range(block["replications"]):
        seed = block["seed"] + rep
        independent = [make_call(cycles, config, np.random.SeedSequence([seed, cid]), stop)
                       for cid in range(1, max(populations) + 1)]
        for mode, counts in (("independent", populations), ("synchronized", stress)):
            for n in counts:
                calls = independent[:n] if mode == "independent" else [independent[0]] * n
                if n:
                    metrics, curve = run_scenario(calls, capacity, buffer, start, stop, q_grid,
                                                  delay_grid, virtual=mode == "independent")
                else:
                    metrics = dict(utilization=0, loss=0, offered_packets=0, lost_packets=0,
                                   peak_waiting_bytes=0, p50_ms=0, p95_ms=0, p99_ms=0)
                    curve = dict(finite_queue=np.zeros_like(q_grid),
                                 delay_counts=np.zeros_like(delay_grid), delivered=0)
                    if mode == "independent":
                        metrics["virtual_tail_at_buffer"] = 0
                        curve["virtual_queue"] = np.zeros_like(q_grid)
                replicate_rows.append({"mode": mode, "calls": n, "seed": seed, **metrics})
                curves.setdefault((mode, n), []).append(curve)
        print(f"Completed replication {rep + 1}/{block['replications']}", flush=True)

    fields = list(dict.fromkeys(key for row in replicate_rows for key in row))
    with (out / "replications.csv").open("w", newline="") as file:
        writer = csv.DictWriter(file, fieldnames=fields)
        writer.writeheader()
        writer.writerows(replicate_rows)
    summaries, queue_rows, delay_rows = {}, [], []
    for (mode, n), runs in curves.items():
        rows = [r for r in replicate_rows if r["mode"] == mode and r["calls"] == n]
        metrics = {k: mean_ci([r[k] for r in rows]) for k in rows[0]
                   if k not in ("mode", "calls", "seed")}
        metrics["total_observed_losses"] = sum(r["lost_packets"] for r in rows)
        metrics["total_offered_packets"] = sum(r["offered_packets"] for r in rows)
        summaries.setdefault(mode, {})[n] = metrics
        finite = np.mean([r["finite_queue"] for r in runs], axis=0)
        infinite = (np.mean([r["virtual_queue"] for r in runs], axis=0)
                    if mode == "independent" else np.full(len(q_grid), np.nan))
        queue_rows.extend(dict(mode=mode, calls=n, threshold_bytes=q, finite_ccdf=f,
                               virtual_ccdf=v if np.isfinite(v) else "")
                          for q, f, v in zip(q_grid, finite, infinite))
        delivered = sum(r["delivered"] for r in runs)
        if delivered:
            pooled = np.sum([r["delay_counts"] for r in runs], axis=0) / delivered
            delay_rows.extend(dict(mode=mode, calls=n, delay_ms=q, cdf=p)
                              for q, p in zip(delay_grid, pooled))
    write_csv(out / "queue_ccdf.csv", queue_rows)
    write_csv(out / "delay_cdf.csv", delay_rows)
    predictions = {
        n: {"packet_bound": rule.statistical.bound(n, buffer),
            "time_bound": rule.statistical.bound(n, buffer, packet=False)}
        for n in populations
    }
    data = {"config": config, "calibration": descriptors, "admitted": margins,
            "predictions": predictions, "simulation": summaries}
    (out / "results.json").write_text(json.dumps(data, indent=2) + "\n")
    from plots import plot_results
    plot_results(out, config, comparisons, queue_rows, delay_rows, margins)


def run_single(args, cycles, config, rule):
    epsilon = config["cac"]["main_epsilon"] if args.epsilon is None else args.epsilon
    start, stop = measurement(config["validation"])
    population = 0
    for new_count in range(1, args.calls + 1):
        if not rule.allows(args.policy, new_count, epsilon):
            break
        population = new_count
    calls = [make_call(cycles, config, np.random.SeedSequence([args.seed, 1 if args.sync else cid]), stop)
             for cid in range(1, population + 1)]
    if args.trace:
        with args.trace.open("w", newline="") as file:
            writer = csv.writer(file)
            writer.writerow(["call_id", "packet_id", "generation_s", "bytes", "status",
                             "shaper_event_s", "link_start_s", "link_end_s"])
            for cid, call in enumerate(calls, 1):
                for pid, at, size, reason in call.shaped.drops:
                    writer.writerow([cid, pid, call.source_packets[pid - 1][1], size, reason,
                                     at, None, None])

            def record(at, cid, pid, size, status, begin, end):
                writer.writerow([cid, pid, calls[cid - 1].source_packets[pid - 1][1], size,
                                 status, at, begin, end])

            result = link.simulate(multiplex(calls), rule.capacity, rule.buffer, start, stop, record)
    else:
        result = link.simulate(multiplex(calls), rule.capacity, rule.buffer, start, stop)
    print(json.dumps(dict(requested=args.calls, admitted=population, rejected=args.calls - population,
                          utilization=result.busy_seconds / (stop - start),
                          packet_loss=result.dropped / result.offered if result.offered else None),
                     indent=2))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--config", type=Path, default=ROOT / "config.json")
    parser.add_argument("--output", type=Path, default=ROOT / "analysis")
    parser.add_argument("--dimension-only", action="store_true")
    parser.add_argument("--policy", choices=[p.value for p in Policy])
    parser.add_argument("--calls", type=int, default=10)
    parser.add_argument("--seed", type=int, default=33200)
    parser.add_argument("--epsilon", type=float)
    parser.add_argument("--sync", action="store_true")
    parser.add_argument("--trace", type=Path)
    args = parser.parse_args()
    config = json.loads(args.config.read_text())
    phase = config["source"]["phase_max_seconds"]
    for name in ("calibration", "validation"):
        start, stop = measurement(config[name])
        if not math.isfinite(stop) or not 0 <= start < stop or not 0 <= phase < stop:
            parser.error(f"Invalid phase or measurement interval for {name}")
    if config["calibration"]["replications"] < 1 or config["validation"]["replications"] < 2:
        parser.error("Specify at least one calibration run and two validation runs")
    capacity = config["link"]["capacity_bytes_per_s"]
    buffer = config["link"]["buffer_bytes"]
    eps = config["cac"]["main_epsilon"]
    if (eps not in config["cac"]["epsilons"] or not math.isfinite(capacity)
            or capacity <= 0 or not isinstance(buffer, int) or buffer < 0 or args.calls < 0):
        parser.error("Invalid link, population, or primary epsilon")
    cycles = source.fit_cycles(threshold=config["source"]["clustering_seconds"])
    bound, descriptors = calibrate(cycles, config)
    s = config["shaper"]
    rule = AdmissionControl(capacity, buffer, s["mu"], s["rho"], s["b"], bound)
    if args.dimension_only:
        for policy in Policy:
            print(policy.value, [(epsilon, rule.maximum(policy, epsilon))
                                 for epsilon in config["cac"]["epsilons"]])
        print([(n, rule.statistical.bound(n, buffer)) for n in range(1, bound.max_stable + 2)])
        print(json.dumps(descriptors, indent=2))
    elif args.policy:
        run_single(args, cycles, config, rule)
    else:
        run_experiments(cycles, config, rule, descriptors, args.output)


if __name__ == "__main__":
    main()
