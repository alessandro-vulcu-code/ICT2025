#Exploratory Data Analysis

from __future__ import annotations

from pathlib import Path

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt
import numpy as np 
import pandas as pd

from beacon import config
from beacon.data import clean_keyboard, load_keyboard


BAR_COLOR = "#257de0"
INK = "#191919"  # titles
INK_SECONDARY = "#666666"
GRID = "#e6e6e6"

# --------------------------------------------------------------------------------------
# Derived columns
# --------------------------------------------------------------------------------------

def add_down_down(df: pd.DataFrame) -> pd.DataFrame:
    return df.assign(dd=df.groupby("segment")["t_start"].diff())

# --------------------------------------------------------------------------------------
# Tables
# --------------------------------------------------------------------------------------

def segment_summary(df: pd.DataFrame) -> pd.DataFrame:
    g = df.groupby("segment")
    span_s = g["t_release"].max() - g["t_start"].min()  # first press to last release, seconds
    out = pd.DataFrame(
        {
            "participant": g["participant"].first(),
            "session": g["session"].first(),
            "n_presses": g.size(),
            "minutes": span_s / 60,
            "dwell_median_ms": g["dur"].median() * 1000,  # seconds -> milliseconds
            "dd_median_ms": g["dd"].median() * 1000,
        }
    )
    out["presses_per_min"] = out["n_presses"] / out["minutes"]
    return out

def participant_summary(df: pd.DataFrame, segments: pd.DataFrame) -> pd.DataFrame:
    g = df.groupby("participant")
    out = pd.DataFrame(
        {
            "n_sessions": g["session"].nunique(),
            "n_segments": g["segment"].nunique(),
            "n_presses": g.size(),
            "minutes": segments.groupby("participant")["minutes"].sum(),
            "dwell_median_ms": g["dur"].median() * 1000,
            "dd_median_ms": g["dd"].median() * 1000,
            "masked_share": g["key_class"].apply(lambda s: (s == "masked").mean()),  # typing outside play
        }
    )
    out["presses_per_min"] = out["n_presses"] / out["minutes"]
    return out.sort_values("n_presses", ascending=False)


def key_frequency(df: pd.DataFrame, top: int = 20) -> pd.DataFrame:
    counts = df["key_norm"].value_counts()  # key -> number of presses, sorted descending
    out = counts.head(top).rename("count").to_frame()
    out["share"] = out["count"] / counts.sum()
    return out

# --------------------------------------------------------------------------------------
# Figures
# --------------------------------------------------------------------------------------

def _style(ax: plt.Axes, title: str, xlabel: str, ylabel: str) -> None:
    ax.set_title(title, loc="left", color=INK, fontsize=12)
    ax.set_xlabel(xlabel, color=INK_SECONDARY)
    ax.set_ylabel(ylabel, color=INK_SECONDARY)
    ax.tick_params(colors=INK_SECONDARY, labelsize=8)
    ax.grid(color=GRID, linewidth=0.8)
    ax.set_axisbelow(True)  # grid under the bars
    for side in ("top", "right"):
        ax.spines[side].set_visible(False)
    for side in ("left", "bottom"):
        ax.spines[side].set_color(GRID)
        
        
def plot_presses_per_participant(people: pd.DataFrame, path: Path) -> None:
    data = people.sort_values("n_presses")  # smallest at the bottom, largest at the top
    fig, ax = plt.subplots(figsize=(7, 7))
    ax.barh(data.index, data["n_presses"], color=BAR_COLOR, height=0.7)
    ax.set_xscale("log")  # values range from ~250 to ~340,000: a linear axis would hide the small ones
    for y, (n, s) in enumerate(zip(data["n_presses"], data["n_sessions"])):
        ax.text(n * 1.08, y, f"{s} sess.", va="center", fontsize=7, color=INK_SECONDARY)  # label at bar end
    ax.set_xlim(right=data["n_presses"].max() * 4)  # room for the labels
    _style(ax, "Key presses per participant", "key presses (log scale)", "")
    ax.grid(axis="y", visible=False)  # horizontal bars only need vertical grid lines
    fig.tight_layout()
    fig.savefig(path, dpi=150)
    plt.close(fig)  # free memory


def plot_top_keys(keys: pd.DataFrame, path: Path) -> None:
    data = keys.iloc[::-1]  # reverse so the most used key ends up at the top
    fig, ax = plt.subplots(figsize=(6, 6))
    ax.barh(data.index, data["share"] * 100, color=BAR_COLOR, height=0.7)
    _style(ax, f"Top {len(keys)} keys", "share of all presses (%)", "")
    ax.grid(axis="y", visible=False)
    fig.tight_layout()
    fig.savefig(path, dpi=150)
    plt.close(fig)

def plot_dwell_by_participant(df: pd.DataFrame, path: Path, max_ms: float = 600) -> None:
    dwell_ms = df["dur"] * 1000
    order = dwell_ms.groupby(df["participant"]).median().sort_values().index  # participants by median
    groups = [dwell_ms[df["participant"] == p].to_numpy() for p in order]  # one array per participant
    fig, ax = plt.subplots(figsize=(10, 4.5))
    ax.boxplot(
        groups,
        tick_labels=list(order),
        showfliers=False,  # hide individual outliers (long holds); the whiskers show the range
        widths=0.6,
        patch_artist=True,  # needed to fill the boxes
        boxprops={"facecolor": BAR_COLOR, "edgecolor": BAR_COLOR},
        medianprops={"color": "white", "linewidth": 1.5},
        whiskerprops={"color": INK_SECONDARY},
        capprops={"color": INK_SECONDARY},
    )
    ax.set_ylim(0, max_ms)
    ax.tick_params(axis="x", rotation=90)
    _style(ax, "Dwell time per participant (sorted by median)", "", "dwell time (ms)")
    ax.grid(axis="x", visible=False)
    fig.tight_layout()
    fig.savefig(path, dpi=150)
    plt.close(fig)


def plot_down_down_hist(df: pd.DataFrame, path: Path) -> None:
    dd = df["dd"].dropna()
    dd = dd[dd > 0]  # log scale cannot show 0 (two keys pressed in the same millisecond)
    bins = np.logspace(-3, 2, 80)  # 80 bins evenly spaced on a log scale between 10^-3 and 10^2 s
    fig, ax = plt.subplots(figsize=(7, 4))
    ax.hist(dd, bins=bins, color=BAR_COLOR, edgecolor="white", linewidth=0.5)
    ax.set_xscale("log")
    _style(ax, "Time between consecutive key-downs", "seconds (log scale)", "key presses")
    ax.grid(axis="x", visible=False)
    fig.tight_layout()
    fig.savefig(path, dpi=150)
    plt.close(fig)
    
# --------------------------------------------------------------------------------------
# Entry point
# --------------------------------------------------------------------------------------

def main(out_dir: Path = config.RESULTS_DIR) -> None:
    clean, _ = clean_keyboard(load_keyboard())  # the report is already saved by beacon.data
    clean = add_down_down(clean)

    segments = segment_summary(clean)
    people = participant_summary(clean, segments)
    keys = key_frequency(clean)

    fig_dir = out_dir / "figures"
    fig_dir.mkdir(parents=True, exist_ok=True)
    segments.to_csv(out_dir / "eda_segments.csv")
    people.to_csv(out_dir / "eda_participants.csv")
    keys.to_csv(out_dir / "eda_top_keys.csv")

    plot_presses_per_participant(people, fig_dir / "presses_per_participant.png")
    plot_top_keys(keys, fig_dir / "top_keys.png")
    plot_dwell_by_participant(clean, fig_dir / "dwell_by_participant.png")
    plot_down_down_hist(clean, fig_dir / "down_down_hist.png")

    with pd.option_context("display.width", 200, "display.float_format", "{:.3f}".format):
        print(people.to_string())
        print()
        print(keys.to_string())
    print(f"\ntables in {out_dir}, figures in {fig_dir}")


if __name__ == "__main__":
    main()