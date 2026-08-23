"""Figure 4.5 - Spider-to-BIRD transfer.

Rebuilds dissertation Figure 4.5 (Results, section 4.4) as a clean,
publication-ready PNG. The previous draft filed this chart under the working
number 4_4; the correct dissertation number is 4.5.

What it shows
-------------
For each of the six models, the execution-accuracy change (percentage points)
produced by the SAME English-trained adapter on two benchmarks:

    Spider          (the benchmark it was fine-tuned on)
    BIRD Mini-Dev   (a separately constructed English benchmark)

Training condition and evaluation language are held constant, so the benchmark
is the only thing that differs. Every model gained less on BIRD than on Spider,
two models declined on BIRD, and the largest BIRD improvement was +3.80 points.

This is a presentation redesign only. No z-scores, significance stars or
confidence intervals are drawn - those are in Appendix D, Table D.4.

Data source
-----------
    <repo>/results/statistical_outputs/A5_bird_vs_spider_gain.csv

Values are read at full precision and rounded to 2 dp for the labels, matching
the dissertation. If the repository is not found, the script falls back to the
verified reported values and says so.

Run:
    py -3 "figure 4.5 spider to bird transfer.py"
"""

from __future__ import annotations

import os
from pathlib import Path

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt
import numpy as np

# ---------------------------------------------------------------------------
# Where the repository lives. Override with the WELSH_T2S_REPO env var.
# ---------------------------------------------------------------------------
DEFAULT_REPO = Path(r"C:\Users\aled_\src\Welsh-Text-2-SQL-with-Small-Languge-Models")
OUT_DIR = Path(__file__).resolve().parent
OUT_PNG = OUT_DIR / "figure 4.5 spider to bird transfer.png"

# Same model order as Figure 4.4: family, then size.
MODELS = [
    ("Gemma 3 4B", "gemma3_4b"),
    ("Gemma 3 12B", "gemma3_12b"),
    ("Qwen 3.5 4B", "qwen35_4b"),
    ("Qwen 3.5 9B", "qwen35_9b"),
    ("Ministral 3 3B", "ministral3_3b"),
    ("Ministral 3 8B", "ministral3_8b"),
]

# Reported values (percentage points): assertion target when the CSV is
# present, fallback when it is not.
REPORTED_SPIDER = np.array([7.49, 2.33, 6.61, 7.78, 23.92, 15.70])
REPORTED_BIRD = np.array([-0.20, -2.40, 1.00, 0.80, 3.80, 2.60])

# Same colour system as Figure 4.4 (Okabe-Ito blue and vermillion).
COL_SPIDER = "#1B6CA8"
COL_BIRD = "#D55E00"
COL_LINK = "#B7C0CA"
COL_TEXT = "#22262B"
COL_GRID = "#DDE2E8"
COL_AXIS = "#9AA3AD"
COL_ZERO = "#5B636C"


def fmt(value: float) -> str:
    """Signed 2 dp label using the typographic minus, matching the axis ticks."""
    return f"{value:+.2f}".replace("-", "−")


def repo_root() -> Path:
    return Path(os.environ.get("WELSH_T2S_REPO", str(DEFAULT_REPO)))


def load_gains():
    """Return (spider gains, bird gains, source_label) in points."""
    a5 = repo_root() / "results" / "statistical_outputs" / "A5_bird_vs_spider_gain.csv"
    if not a5.is_file():
        print(f"[note] {a5} not found - using the verified reported values.")
        return REPORTED_SPIDER, REPORTED_BIRD, "reported values"

    import pandas as pd

    tab = pd.read_csv(a5).set_index("model")
    spider = np.array([float(tab.loc[key, "spider_gain_pts"]) for _l, key in MODELS])
    bird = np.array([float(tab.loc[key, "bird_gain_pts"]) for _l, key in MODELS])

    # The figure must reproduce the dissertation numbers exactly at 2 dp.
    assert np.allclose(np.round(spider, 2), REPORTED_SPIDER, atol=1e-9)
    assert np.allclose(np.round(bird, 2), REPORTED_BIRD, atol=1e-9)
    # Sanity: the sign of every value is preserved as reported.
    assert list(np.sign(np.round(bird, 2))) == list(np.sign(REPORTED_BIRD))
    return spider, bird, str(a5)


def style() -> None:
    """Calibri to match the dissertation, with documented fallbacks."""
    plt.rcParams.update(
        {
            "font.family": "sans-serif",
            "font.sans-serif": ["Calibri", "Carlito", "Arial", "Helvetica", "DejaVu Sans"],
            "font.size": 10.5,
            "axes.titlesize": 12.5,
            "axes.labelsize": 10.5,
            "xtick.labelsize": 10,
            "ytick.labelsize": 10.5,
            "axes.edgecolor": COL_AXIS,
            "text.color": COL_TEXT,
            "axes.labelcolor": COL_TEXT,
            "xtick.color": COL_TEXT,
            "ytick.color": COL_TEXT,
            "figure.facecolor": "white",
            "axes.facecolor": "white",
            "savefig.facecolor": "white",
        }
    )


def build(spider: np.ndarray, bird: np.ndarray):
    labels = [m[0] for m in MODELS]
    y = np.arange(len(labels))

    fig, ax = plt.subplots(figsize=(8.0, 5.0), constrained_layout=True)

    # Connector drawn from Spider to BIRD, arrow head at the BIRD end, so the
    # eye reads the contraction as a movement rather than as two loose dots.
    for row in y:
        ax.annotate(
            "",
            xy=(bird[row], row),
            xytext=(spider[row], row),
            arrowprops=dict(
                arrowstyle="-|>,head_width=0.22,head_length=0.45",
                color=COL_LINK,
                linewidth=2.2,
                shrinkA=7,
                shrinkB=7,
            ),
            zorder=1,
        )

    ax.scatter(spider, y, s=80, marker="D", color=COL_SPIDER, edgecolor="white",
               linewidth=1.0, label="Spider (fine-tuned benchmark)", zorder=3)
    ax.scatter(bird, y, s=88, marker="o", color=COL_BIRD, edgecolor="white",
               linewidth=1.0, label="BIRD Mini-Dev (held-out benchmark)", zorder=3)

    # Spider labels sit to the right of the marker; BIRD labels to the left.
    # BIRD labels carry a white patch so the zero rule reads as passing behind.
    for row, v in enumerate(spider):
        ax.text(v + 0.55, row, fmt(v), va="center", ha="left",
                fontsize=9.5, color=COL_TEXT, zorder=4)
    for row, v in enumerate(bird):
        ax.text(v - 0.60, row, fmt(v), va="center", ha="right",
                fontsize=9.5, color=COL_TEXT, zorder=4,
                bbox=dict(facecolor="white", edgecolor="none", pad=0.8))

    ax.axvline(0, color=COL_ZERO, linewidth=1.0, zorder=2)

    ax.set_yticks(y, labels)
    ax.invert_yaxis()
    ax.set_ylim(len(labels) - 0.45, -0.55)
    ax.set_xlim(-6.5, 28.0)
    ax.set_xticks(np.arange(-5, 26, 5))
    ax.set_xlabel(
        "Execution-accuracy change after English fine-tuning (percentage points)",
        labelpad=8,
    )
    ax.grid(axis="x", color=COL_GRID, linewidth=0.8)
    ax.set_axisbelow(True)

    for spine in ("top", "right", "left"):
        ax.spines[spine].set_visible(False)
    ax.spines["bottom"].set_color(COL_AXIS)
    ax.spines["bottom"].set_linewidth(0.8)
    ax.tick_params(axis="y", length=0, pad=6)
    ax.tick_params(axis="x", length=3, color=COL_AXIS)

    ax.set_title("Gains did not carry over from Spider to BIRD", loc="left",
                 fontweight="bold", pad=34)
    ax.legend(
        loc="lower left", bbox_to_anchor=(0.0, 1.005), ncol=2, frameon=False,
        handlelength=1.2, columnspacing=2.0, fontsize=10, scatterpoints=1,
    )
    return fig


def main() -> None:
    spider, bird, source = load_gains()
    style()
    fig = build(spider, bird)
    OUT_DIR.mkdir(parents=True, exist_ok=True)
    fig.savefig(OUT_PNG, dpi=400)
    plt.close(fig)
    print(f"source : {source}")
    print(f"written: {OUT_PNG}")


if __name__ == "__main__":
    main()
