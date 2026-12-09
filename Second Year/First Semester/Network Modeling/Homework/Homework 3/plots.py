"""Produce the report's vector plots from the experiment summaries."""
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.ticker import PercentFormatter, MaxNLocator, LogLocator


def plot_results(out, config, dimensioning, queue_rows, delay_rows, admitted):
    buffer = config["link"]["buffer_bytes"]
    eps = config["cac"]["main_epsilon"]
    levels = config["cac"]["epsilons"]
    center = admitted[f"P3_{eps:g}"]
    plt.rcParams.update({"font.size": 10, "axes.spines.top": False, "axes.spines.right": False,
                         "axes.grid": True, "grid.alpha": 0.22, "savefig.bbox": "tight"})
    colors = ("#0072b2", "#a54578", "#00805e")
    fig, ax = plt.subplots(figsize=(7.1, 3.25), layout="constrained")
    x = [r["buffer_bytes"] / 1024 for r in dimensioning]
    styles = ("-", "--", "-.", ":")
    for i, level in enumerate(levels):
        ax.step(x, [r[f"P3_{level:g}"] for r in dimensioning], where="post",
                color=colors[i % len(colors)], lw=1.9, linestyle=styles[i % len(styles)],
                label=f"P3, ε = {level:.1%}")
    ax.step(x, [r["P1"] for r in dimensioning], where="post", label="P1, peak rate",
            color="#4d4d4d", lw=1.4, linestyle="--")
    ax.step(x, [r["P2"] for r in dimensioning], where="post", label="P2, token bucket",
            color="#c05a0a", lw=1.6, linestyle=":")
    ax.axvline(buffer / 1024, color="#666666", lw=0.9, alpha=0.7)
    ax.set(xlabel="Physical queue capacity (KiB)", ylabel="Maximum admitted calls",
           xlim=(x[0], x[-1]), ylim=(-0.12, None))
    ax.yaxis.set_major_locator(MaxNLocator(integer=True))
    ax.legend(loc="lower right", ncol=2, framealpha=0.95)
    fig.savefig(out / "dimensioning.pdf")
    plt.close(fig)

    fig, ax = plt.subplots(figsize=(7.1, 3.35), layout="constrained")
    selected = [n for n in (center - 1, center, center + 1) if n > 0]
    for n, color in zip(selected, colors):
        rows = [r for r in queue_rows if r["mode"] == "independent" and r["calls"] == n]
        for metric, style in (("virtual_ccdf", "-"), ("finite_ccdf", "--")):
            points = [(r["threshold_bytes"] / 1024, r[metric]) for r in rows if r[metric] > 0]
            if points:
                x, y = zip(*points)
                ax.step(x, y, where="post", color=color, linestyle=style, lw=1.6,
                        label=f"N = {n}, {'virtual' if metric == 'virtual_ccdf' else 'finite'}")
    ax.axhline(eps, color="black", lw=1.05, linestyle=":", label=f"Target ε = {eps:.1%}")
    ax.axvline(buffer / 1024, color="#666666", lw=0.9, alpha=0.75)
    ax.set(xlabel="Waiting-byte threshold (KiB)", ylabel="Time fraction above threshold",
           xlim=(0, max(1, buffer / 1024 * 1.62)), ylim=(1e-6, 1), yscale="log")
    ax.yaxis.set_major_locator(LogLocator(base=10, numticks=8))
    ax.legend(loc="upper right", ncol=2, framealpha=0.95, fontsize=8)
    fig.savefig(out / "queue_ccdf.pdf")
    plt.close(fig)

    fig, ax = plt.subplots(figsize=(7.1, 2.95), layout="constrained")
    for n, color in zip(selected, colors):
        rows = [r for r in delay_rows if r["mode"] == "independent" and r["calls"] == n]
        ax.step([r["delay_ms"] for r in rows], [r["cdf"] for r in rows],
                where="post", label=f"N = {n}", lw=1.6, color=color)
    ax.set(xlabel="Bottleneck delay of delivered packets (ms)", ylabel="Packet CDF",
           xlim=(0, max(8, 1100 * buffer / config["link"]["capacity_bytes_per_s"])), ylim=(0, 1.03))
    ax.yaxis.set_major_formatter(PercentFormatter(xmax=1))
    ax.legend(loc="lower right")
    fig.savefig(out / "delay_cdf.pdf")
    plt.close(fig)
