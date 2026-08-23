"""Figure 4.4 - Cross-language transfer.

Rebuilds dissertation Figure 4.4 (Results, section 4.4) as a clean,
publication-ready PNG.

What it shows
-------------
For each of the six models, the execution-accuracy gain (percentage points) of
a fine-tuned adapter when it is tested in the language it was NOT trained on,
measured against the same base model on that same test language:

    Welsh-trained adapter   tested on English Spider
    English-trained adapter tested on Welsh   Spider

All twelve values are positive: task learning transferred in both directions,
though the size varies considerably by model.

This is a presentation redesign only. No number is recalculated by a different
method, and no uncertainty or significance annotation is added.

Data sources
------------
    <repo>/results/results_summary_all.csv                          (primary)
    <repo>/results/statistical_outputs/A4_gain_decomposition.csv    (cross-check)

results_summary_all.csv stores execution_accuracy rounded to 4 dp over
n_items = 2057 Spider items. The exact number of correct items is recovered as
round(accuracy * n_items), which reproduces the dissertation values to 2 dp
(e.g. Gemma 3 12B Welsh->English = 54/2057 = +2.63 pts, not the +2.62 that the
rounded 4 dp accuracies would give).

If the repository is not found, the script falls back to the verified reported
values and says so, so the figure can always be rebuilt.

Run:
    py -3 "figure 4.4 cross-language transfer.py"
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
OUT_PNG = OUT_DIR / "figure 4.4 cross-language transfer.png"

# Dissertation model order: family, then size. The second field matches the
# CSV base_model string (compared lower-case), the third the statistical key.
MODELS = [
    ("Gemma 3 4B", "unsloth/gemma-3-4b-it", "gemma3_4b"),
    ("Gemma 3 12B", "unsloth/gemma-3-12b-it", "gemma3_12b"),
    ("Qwen 3.5 4B", "unsloth/qwen3.5-4b", "qwen35_4b"),
    ("Qwen 3.5 9B", "unsloth/qwen3.5-9b", "qwen35_9b"),
    ("Ministral 3 3B", "unsloth/ministral-3-3b-instruct-2512", "ministral3_3b"),
    ("Ministral 3 8B", "unsloth/ministral-3-8b-instruct-2512", "ministral3_8b"),
]

# Values as reported in the dissertation, in percentage points. Used as an
# assertion target when the CSVs are present, and as the fallback when not.
REPORTED_WELSH_TO_ENGLISH = np.array([11.47, 2.63, 8.65, 8.36, 23.87, 14.34])
REPORTED_ENGLISH_TO_WELSH = np.array([8.17, 3.74, 10.45, 11.76, 21.44, 14.54])

# Colour-blind-safe pair (Okabe-Ito blue and vermillion). Their lightness
# differs, so they also separate in greyscale print.
COL_WELSH_TRAIN = "#1B6CA8"
COL_ENGLISH_TRAIN = "#D55E00"
COL_TEXT = "#22262B"
COL_GRID = "#DDE2E8"
COL_AXIS = "#9AA3AD"


def repo_root() -> Path:
    return Path(os.environ.get("WELSH_T2S_REPO", str(DEFAULT_REPO)))


def load_gains():
    """Return (welsh->english, english->welsh, source_label) in points."""
    summary = repo_root() / "results" / "results_summary_all.csv"
    if not summary.is_file():
        print(f"[note] {summary} not found - using the verified reported values.")
        return REPORTED_WELSH_TO_ENGLISH, REPORTED_ENGLISH_TO_WELSH, "reported values"

    import pandas as pd

    df = pd.read_csv(summary)
    df["base_key"] = df["base_model"].str.lower()

    def correct_items(mask):
        rows = df[mask]
        if len(rows) != 1:
            raise SystemExit(f"expected exactly one matching run, found {len(rows)}")
        row = rows.iloc[0]
        n = int(row["n_items"])
        # Undo the 4 dp rounding stored in the CSV.
        return int(round(float(row["execution_accuracy"]) * n)), n

    w2e, e2w = [], []
    for _label, base, _key in MODELS:
        base_l = base.lower()
        for train, test, bucket in (("welsh", "english", w2e), ("english", "welsh", e2w)):
            k_base, n = correct_items(
                (df["base_key"] == base_l)
                & (~df["is_finetune"])
                & (df["condition"] == test)
            )
            k_ft, n_ft = correct_items(
                (df["base_key"] == base_l)
                & (df["is_finetune"])
                & (df["train_condition"] == train)
                & (df["condition"] == test)
            )
            assert n == n_ft, "base and adapter evaluated on different item counts"
            bucket.append(100.0 * (k_ft - k_base) / n)

    w2e_arr, e2w_arr = np.array(w2e), np.array(e2w)

    # Cross-check the English-trained -> Welsh-tested direction against the
    # language-neutral column of the gain-decomposition table.
    a4 = repo_root() / "results" / "statistical_outputs" / "A4_gain_decomposition.csv"
    if a4.is_file():
        dec = pd.read_csv(a4).set_index("model")
        for i, (_label, _base, key) in enumerate(MODELS):
            expected = float(dec.loc[key, "language_neutral_pts"])
            assert abs(expected - e2w_arr[i]) < 0.02, f"A4 mismatch for {key}"

    # The figure must reproduce the dissertation numbers exactly at 2 dp.
    assert np.allclose(np.round(w2e_arr, 2), REPORTED_WELSH_TO_ENGLISH, atol=1e-9)
    assert np.allclose(np.round(e2w_arr, 2), REPORTED_ENGLISH_TO_WELSH, atol=1e-9)
    return w2e_arr, e2w_arr, str(summary)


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


def build(w2e: np.ndarray, e2w: np.ndarray):
    labels = [m[0] for m in MODELS]
    y = np.arange(len(labels))
    h = 0.34

    fig, ax = plt.subplots(figsize=(8.0, 5.0), constrained_layout=True)

    bars_w = ax.barh(
        y - h / 2 - 0.015, w2e, height=h, color=COL_WELSH_TRAIN,
        label="Trained on Welsh, tested on English", zorder=2,
    )
    bars_e = ax.barh(
        y + h / 2 + 0.015, e2w, height=h, color=COL_ENGLISH_TRAIN,
        label="Trained on English, tested on Welsh", zorder=2,
    )

    for bars in (bars_w, bars_e):
        for bar in bars:
            v = bar.get_width()
            ax.text(
                v + 0.45, bar.get_y() + bar.get_height() / 2, f"+{v:.2f}",
                va="center", ha="left", fontsize=9.5, color=COL_TEXT, zorder=3,
            )

    ax.set_yticks(y, labels)
    ax.invert_yaxis()
    ax.set_ylim(len(labels) - 0.45, -0.55)
    ax.set_xlim(0, 27)
    ax.set_xticks(np.arange(0, 26, 5))
    ax.set_xlabel(
        "Execution-accuracy gain over the base model (percentage points)", labelpad=8
    )
    ax.grid(axis="x", color=COL_GRID, linewidth=0.8)
    ax.set_axisbelow(True)

    for spine in ("top", "right", "left"):
        ax.spines[spine].set_visible(False)
    ax.spines["bottom"].set_color(COL_AXIS)
    ax.spines["bottom"].set_linewidth(0.8)
    ax.tick_params(axis="y", length=0, pad=6)
    ax.tick_params(axis="x", length=3, color=COL_AXIS)

    ax.set_title("Cross-language transfer gains", loc="left", fontweight="bold", pad=34)
    ax.legend(
        loc="lower left", bbox_to_anchor=(0.0, 1.005), ncol=2, frameon=False,
        handlelength=1.4, handleheight=1.0, columnspacing=2.0, fontsize=10,
    )
    return fig


def main() -> None:
    w2e, e2w, source = load_gains()
    style()
    fig = build(w2e, e2w)
    OUT_DIR.mkdir(parents=True, exist_ok=True)
    fig.savefig(OUT_PNG, dpi=400)
    plt.close(fig)
    print(f"source : {source}")
    print(f"written: {OUT_PNG}")


if __name__ == "__main__":
    main()
