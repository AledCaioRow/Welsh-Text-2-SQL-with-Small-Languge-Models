"""Figure 4.2 - Paired base-model outcomes, English against Welsh.

Rebuilds dissertation Figure 4.2 (Results, section 4.1) as a clean,
publication-ready PNG.

Caption it supports
-------------------
"Paired base-model outcomes for all 2,057 English and Welsh questions. Counts
are shown as a percentage of each model's test set."

Every question sits in exactly one of four cells: correct in both languages,
correct in English only, correct in Welsh only, or incorrect in both. The point
of the figure is that the Welsh penalty is not one-way - some questions were
solved only in Welsh - but English-only successes outnumbered those reversals in
every model.

This is a presentation redesign only; no number is recalculated by a different
method.

Data sources
------------
    <repo>/results/statistical_outputs/A7_base_penalty_tests.csv
        columns b (correct in English only) and c (correct in Welsh only)
    <repo>/results/statistical_outputs/A1_did_penalty_vs_frontier.csv
        columns base_en and base_cy at full precision

"Correct in both" is recovered as round(base_en * n) - b, and is checked against
round(base_cy * n) - c, which must agree. "Incorrect in both" is the remainder of
the 2,057 items. Across the six models this reproduces the reported totals:
5,173 correct in both, 2,809 English only, 769 Welsh only, 3,591 incorrect in both.

Run:
    py -3 "figure 4.2 paired base outcomes.py"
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
OUT_PNG = OUT_DIR / "figure 4.2 paired base outcomes.png"

N_ITEMS = 2057

# Same model order as the rest of the Results figures: family, then size.
MODELS = [
    ("Gemma 3 4B", "gemma3_4b"),
    ("Gemma 3 12B", "gemma3_12b"),
    ("Qwen 3.5 4B", "qwen35_4b"),
    ("Qwen 3.5 9B", "qwen35_9b"),
    ("Ministral 3 3B", "ministral3_3b"),
    ("Ministral 3 8B", "ministral3_8b"),
]

# Verified counts, in the column order below. Assertion target when the CSVs are
# present, fallback when they are not.
# columns: correct in both, English only, Welsh only, incorrect in both
REPORTED_COUNTS = np.array(
    [
        [604, 645, 97, 711],
        [1144, 389, 82, 442],
        [911, 495, 139, 512],
        [1022, 414, 146, 475],
        [555, 512, 138, 852],
        [937, 354, 167, 599],
    ]
)
CATEGORIES = [
    "Correct in both",
    "Correct in English only",
    "Correct in Welsh only",
    "Incorrect in both",
]

# Shared colour system. Blue marks the English side of a comparison and
# vermillion the Welsh side, as in Figures 4.1 and 4.4. Green marks agreement
# between the two languages, grey marks failure in both. All four are
# Okabe-Ito colours, so they stay distinguishable for colour-blind readers.
COL_BOTH = "#009E73"
COL_EN_ONLY = "#1B6CA8"
COL_CY_ONLY = "#D55E00"
COL_NEITHER = "#C9CFD6"
COL_TEXT = "#22262B"
COL_GRID = "#DDE2E8"
COL_AXIS = "#9AA3AD"

SEGMENT_COLOURS = [COL_BOTH, COL_EN_ONLY, COL_CY_ONLY, COL_NEITHER]
# White text on the three saturated segments, dark text on the pale grey one.
SEGMENT_TEXT = ["white", "white", "white", COL_TEXT]


def repo_root() -> Path:
    return Path(os.environ.get("WELSH_T2S_REPO", str(DEFAULT_REPO)))


def load_counts():
    """Return (counts array of shape (6, 4), source_label)."""
    a7 = repo_root() / "results" / "statistical_outputs" / "A7_base_penalty_tests.csv"
    a1 = repo_root() / "results" / "statistical_outputs" / "A1_did_penalty_vs_frontier.csv"
    if not (a7.is_file() and a1.is_file()):
        print(f"[note] {a7} not found - using the verified reported counts.")
        return REPORTED_COUNTS, "reported counts"

    import pandas as pd

    tests = pd.read_csv(a7).set_index("model")
    did = pd.read_csv(a1).set_index("model")

    rows = []
    for _label, key in MODELS:
        n = int(tests.loc[key, "n"])
        assert n == N_ITEMS, "unexpected item count"
        en_only = int(tests.loc[key, "b"])
        cy_only = int(tests.loc[key, "c"])
        both_en = int(round(float(did.loc[key, "base_en"]) * n)) - en_only
        both_cy = int(round(float(did.loc[key, "base_cy"]) * n)) - cy_only
        assert both_en == both_cy, f"{key}: the two routes to 'correct in both' disagree"
        neither = n - both_en - en_only - cy_only
        rows.append([both_en, en_only, cy_only, neither])

    counts = np.array(rows)
    assert (counts.sum(axis=1) == N_ITEMS).all(), "rows must sum to the test set"
    assert (counts == REPORTED_COUNTS).all(), "counts differ from the verified table"
    # Reported six-model totals, section 4.1.
    assert list(counts.sum(axis=0)) == [5173, 2809, 769, 3591]
    return counts, f"{a7} + {a1}"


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


def build(counts: np.ndarray):
    labels = [m[0] for m in MODELS]
    y = np.arange(len(labels))
    pct = 100.0 * counts / N_ITEMS

    fig, ax = plt.subplots(figsize=(8.0, 5.0), constrained_layout=True)

    left = np.zeros(len(labels))
    for col, (name, colour, text_colour) in enumerate(
        zip(CATEGORIES, SEGMENT_COLOURS, SEGMENT_TEXT)
    ):
        widths = pct[:, col]
        ax.barh(y, widths, left=left, height=0.62, color=colour, label=name,
                edgecolor="white", linewidth=1.0, zorder=2)
        for row, (w, l) in enumerate(zip(widths, left)):
            ax.text(l + w / 2, row, f"{w:.1f}", va="center", ha="center",
                    fontsize=9.5, color=text_colour, zorder=3)
        left = left + widths

    ax.set_yticks(y, labels)
    ax.invert_yaxis()
    ax.set_ylim(len(labels) - 0.35, -0.65)
    ax.set_xlim(0, 100)
    ax.set_xticks(np.arange(0, 101, 20))
    ax.xaxis.set_major_formatter(lambda v, _pos: f"{v:.0f}%")
    ax.set_xlabel("Share of the 2,057 paired questions", labelpad=8)
    # No grid: a 100% stacked bar is read from its segments, and gridlines
    # drawn over the bars would read as extra segment boundaries.
    ax.grid(False)

    for spine in ("top", "right", "left"):
        ax.spines[spine].set_visible(False)
    ax.spines["bottom"].set_color(COL_AXIS)
    ax.spines["bottom"].set_linewidth(0.8)
    ax.tick_params(axis="y", length=0, pad=6)
    ax.tick_params(axis="x", length=3, color=COL_AXIS)

    ax.set_title("English-only successes outnumbered Welsh-only successes in every model",
                 loc="left", fontweight="bold", pad=34)
    ax.legend(
        loc="lower left", bbox_to_anchor=(0.0, 1.005), ncol=4, frameon=False,
        handlelength=1.2, handleheight=1.0, columnspacing=1.4, fontsize=9.5,
    )
    return fig


def main() -> None:
    counts, source = load_counts()
    style()
    fig = build(counts)
    OUT_DIR.mkdir(parents=True, exist_ok=True)
    fig.savefig(OUT_PNG, dpi=400)
    plt.close(fig)
    print(f"source : {source}")
    print(f"written: {OUT_PNG}")


if __name__ == "__main__":
    main()
