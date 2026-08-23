"""Figure 4.1 - Base-model Welsh penalty.

Rebuilds dissertation Figure 4.1 (Results, section 4.1) as a clean,
publication-ready PNG.

Caption it supports
-------------------
"Base English-minus-Welsh accuracy penalties for the six small models. Bars
show the observed penalties, whiskers show paired 95% confidence intervals,
and the dashed line marks the 2.38-point Claude Opus 4.6 reference penalty."

Every small model scored lower in Welsh than in English, every interval sits
well above zero, and every penalty is several times the frontier reference gap.

This is a presentation redesign only. The confidence intervals drawn here are
the ones already computed in the statistical outputs (10,000 paired bootstrap
resamples, seed 3407); nothing is re-estimated.

Data sources
------------
    <repo>/results/statistical_outputs/A7_base_penalty_tests.csv   (penalty, CI)
    <repo>/results/statistical_outputs/A1_did_penalty_vs_frontier.csv  (Opus ref)

Run:
    py -3 "figure 4.1 welsh penalty.py"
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
OUT_PNG = OUT_DIR / "figure 4.1 welsh penalty.png"

# Same model order as the rest of the Results figures: family, then size.
MODELS = [
    ("Gemma 3 4B", "gemma3_4b"),
    ("Gemma 3 12B", "gemma3_12b"),
    ("Qwen 3.5 4B", "qwen35_4b"),
    ("Qwen 3.5 9B", "qwen35_9b"),
    ("Ministral 3 3B", "ministral3_3b"),
    ("Ministral 3 8B", "ministral3_8b"),
]

# Table 4.1 values (percentage points) and the reported 95% intervals.
# Assertion target when the CSVs are present, fallback when they are not.
REPORTED_PENALTY = np.array([26.64, 14.92, 17.31, 13.03, 18.18, 9.09])
REPORTED_CI_LO = np.array([24.31, 12.96, 15.03, 10.84, 15.88, 6.95])
REPORTED_CI_HI = np.array([28.97, 16.89, 19.59, 15.21, 20.48, 11.23])
REPORTED_OPUS = 2.38

# Shared colour system. Blue is the English side of a comparison throughout the
# figure set; the penalty is an English-minus-Welsh quantity, so it is drawn in
# a single neutral-leaning blue with a grey reference rule.
COL_BAR = "#1B6CA8"
COL_ERR = "#123F63"
COL_REF = "#7A828B"
COL_TEXT = "#22262B"
COL_GRID = "#DDE2E8"
COL_AXIS = "#9AA3AD"


def repo_root() -> Path:
    return Path(os.environ.get("WELSH_T2S_REPO", str(DEFAULT_REPO)))


def load_penalties():
    """Return (penalty, ci_lo, ci_hi, opus_reference, source_label)."""
    a7 = repo_root() / "results" / "statistical_outputs" / "A7_base_penalty_tests.csv"
    a1 = repo_root() / "results" / "statistical_outputs" / "A1_did_penalty_vs_frontier.csv"
    if not a7.is_file():
        print(f"[note] {a7} not found - using the verified reported values.")
        return REPORTED_PENALTY, REPORTED_CI_LO, REPORTED_CI_HI, REPORTED_OPUS, "reported values"

    import pandas as pd

    tab = pd.read_csv(a7).set_index("model")
    penalty = np.array([float(tab.loc[k, "penalty_pts"]) for _l, k in MODELS])
    lo = np.array([float(tab.loc[k, "ci_lo"]) for _l, k in MODELS])
    hi = np.array([float(tab.loc[k, "ci_hi"]) for _l, k in MODELS])

    opus = REPORTED_OPUS
    if a1.is_file():
        did = pd.read_csv(a1)
        values = did["opus_penalty_pts"].unique()
        assert len(values) == 1, "expected a single Opus reference penalty"
        opus = float(values[0])

    # The figure must reproduce the reported numbers at the printed precision.
    assert np.allclose(np.round(penalty, 2), REPORTED_PENALTY, atol=1e-9)
    assert np.allclose(np.round(lo, 2), REPORTED_CI_LO, atol=1e-9)
    assert np.allclose(np.round(hi, 2), REPORTED_CI_HI, atol=1e-9)
    assert round(opus, 2) == REPORTED_OPUS
    # Every interval must sit above zero, as reported in the text.
    assert (lo > 0).all()
    return penalty, lo, hi, opus, str(a7)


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


def build(penalty: np.ndarray, lo: np.ndarray, hi: np.ndarray, opus: float):
    labels = [m[0] for m in MODELS]
    y = np.arange(len(labels))

    fig, ax = plt.subplots(figsize=(8.0, 5.0), constrained_layout=True)

    ax.barh(y, penalty, height=0.46, color=COL_BAR, zorder=2,
            label="Welsh penalty (English minus Welsh accuracy)")
    ax.errorbar(
        penalty, y,
        xerr=np.vstack([penalty - lo, hi - penalty]),
        fmt="none", ecolor=COL_ERR, elinewidth=1.4, capsize=4, capthick=1.4, zorder=3,
    )

    for row, (value, high) in enumerate(zip(penalty, hi)):
        ax.text(high + 0.6, row, f"{value:.2f}", va="center", ha="left",
                fontsize=9.5, color=COL_TEXT, zorder=4)

    ax.axvline(opus, color=COL_REF, linewidth=1.2, linestyle=(0, (5, 3)), zorder=1)
    # Reference label sits in the empty band above the first bar, where it
    # cannot collide with a bar, a whisker or a value label.
    ax.text(opus + 0.7, -0.58, f"Claude Opus 4.6 reference ({opus:.2f})",
            va="center", ha="left", fontsize=9.5, color=COL_REF)

    ax.set_yticks(y, labels)
    ax.invert_yaxis()
    ax.set_ylim(len(labels) - 0.35, -0.65)
    ax.set_xlim(0, 33)
    ax.set_xticks(np.arange(0, 31, 5))
    ax.set_xlabel("Welsh penalty: English minus Welsh execution accuracy (percentage points)",
                  labelpad=8)
    ax.grid(axis="x", color=COL_GRID, linewidth=0.8)
    ax.set_axisbelow(True)

    for spine in ("top", "right", "left"):
        ax.spines[spine].set_visible(False)
    ax.spines["bottom"].set_color(COL_AXIS)
    ax.spines["bottom"].set_linewidth(0.8)
    ax.tick_params(axis="y", length=0, pad=6)
    ax.tick_params(axis="x", length=3, color=COL_AXIS)

    ax.set_title("Every base model lost accuracy in Welsh", loc="left",
                 fontweight="bold", pad=16)
    return fig


def main() -> None:
    penalty, lo, hi, opus, source = load_penalties()
    style()
    fig = build(penalty, lo, hi, opus)
    OUT_DIR.mkdir(parents=True, exist_ok=True)
    fig.savefig(OUT_PNG, dpi=400)
    plt.close(fig)
    print(f"source : {source}")
    print(f"written: {OUT_PNG}")


if __name__ == "__main__":
    main()
