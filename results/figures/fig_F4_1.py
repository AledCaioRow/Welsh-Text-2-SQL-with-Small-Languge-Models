# fig_F4_1.py
# Figure F4.1: base Welsh penalty per model, horizontal bars, Spider bench.
# Reads ONLY banked files by absolute path. Deterministic, no network, no interactivity.
# Bars: A1_did_penalty_vs_frontier.csv col own_penalty_pts.
# Whiskers: 95% CI computed as penalty +/- 1.96 x se_pts from A3_heterogeneity.csv
#   (normal approximation on the banked per-model SE; the A1 ci_lo/ci_hi columns are
#   CIs on the difference-in-differences vs Opus, not on the per-model penalty,
#   so they are not used here).
# Dashed reference line: Opus 4.6 penalty, A1 col opus_penalty_pts (2.38 points).
# Output: fig_F4_1.png (300 dpi) and fig_F4_1.pdf in the same folder.

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
import matplotlib.transforms as mtransforms
import pandas as pd
import os
REPO = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", ".."))

A1_PATH = os.path.join(REPO, "results", "stats", "A1_did_penalty_vs_frontier.csv")
A3_PATH = os.path.join(REPO, "results", "stats", "A3_heterogeneity.csv")
OUT_PNG = os.path.join(REPO, "results", "figures", "fig_F4_1.png")
OUT_PDF = os.path.join(REPO, "results", "figures", "fig_F4_1.pdf")

# Palette (colourblind-safe single hue; magnitude is carried by bar length,
# so the figure stays readable in greyscale).
BAR_BLUE = "#2a78d6"
INK = "#0b0b0b"
INK_SECONDARY = "#52514e"
INK_MUTED = "#898781"
GRIDLINE = "#e1e0d9"
BASELINE = "#c3c2b7"
SURFACE = "#ffffff"

DISPLAY_NAME = {
    "ministral3_8b": "Ministral 3 8B",
    "qwen35_9b": "Qwen3.5 9B",
    "gemma3_12b": "Gemma 3 12B",
    "qwen35_4b": "Qwen3.5 4B",
    "ministral3_3b": "Ministral 3 3B",
    "gemma3_4b": "Gemma 3 4B",
}

Z = 1.96  # 95% normal-approximation multiplier


def main():
    a1 = pd.read_csv(A1_PATH)
    a3 = pd.read_csv(A3_PATH)

    assert len(a1) == 6, f"A1 expected 6 rows, got {len(a1)}"
    assert len(a3) == 6, f"A3 expected 6 rows, got {len(a3)}"

    df = a1.merge(a3, on="model", how="inner", validate="one_to_one")
    assert len(df) == 6, "A1/A3 model merge lost rows"
    # Banked penalty must agree between A1 and A3.
    max_diff = (df["own_penalty_pts"] - df["penalty_pts"]).abs().max()
    assert max_diff < 1e-9, f"A1 vs A3 penalty mismatch, max diff {max_diff}"

    opus_vals = df["opus_penalty_pts"].unique()
    assert len(opus_vals) == 1, "opus_penalty_pts not constant in A1"
    opus_penalty = float(opus_vals[0])

    # Sort ascending: smallest penalty at the top, matching Table 4.1 order.
    df = df.sort_values("own_penalty_pts").reset_index(drop=True)
    labels = [DISPLAY_NAME[m] for m in df["model"]]
    penalty = df["own_penalty_pts"].to_numpy()
    half_ci = Z * df["se_pts"].to_numpy()

    fig, ax = plt.subplots(figsize=(7.0, 3.9))
    fig.patch.set_facecolor(SURFACE)
    ax.set_facecolor(SURFACE)

    y = range(len(df))
    ax.barh(y, penalty, height=0.58, color=BAR_BLUE, zorder=3)
    ax.errorbar(penalty, list(y), xerr=half_ci, fmt="none", ecolor=INK,
                elinewidth=1.0, capsize=3, capthick=1.0, zorder=4)

    # Value labels just past each whisker end.
    for yi, p, h in zip(y, penalty, half_ci):
        ax.text(p + h + 0.45, yi, f"{p:.2f}", va="center", ha="left",
                fontsize=9, color=INK)

    # Dashed reference line at the Opus penalty.
    ax.axvline(opus_penalty, color=INK_SECONDARY, linestyle=(0, (4, 3)),
               linewidth=1.2, zorder=2)
    ax.text(opus_penalty + 0.35, -0.62, f"Opus 4.6 penalty {opus_penalty:.2f}",
            va="center", ha="left", fontsize=8.5, color=INK_SECONDARY)

    ax.set_yticks(list(y))
    ax.set_yticklabels(labels, fontsize=10, color=INK)
    ax.set_ylim(5.55, -0.95)  # inverted: smallest penalty on top, headroom for label
    ax.set_xlim(0, 31)
    ax.set_xticks(range(0, 31, 5))
    ax.tick_params(axis="x", labelsize=9, colors=INK_MUTED, length=3)
    ax.tick_params(axis="y", length=0)
    ax.set_xlabel("Welsh penalty, percentage points (English minus Welsh execution accuracy)",
                  fontsize=9.5, color=INK_SECONDARY)

    ax.xaxis.grid(True, color=GRIDLINE, linewidth=0.8, zorder=0)
    ax.set_axisbelow(True)
    for side in ("top", "right", "left"):
        ax.spines[side].set_visible(False)
    ax.spines["bottom"].set_color(BASELINE)
    ax.spines["bottom"].set_linewidth(0.8)

    ax.set_title("Base Welsh penalty by model, Spider bench, n = 2,057 items",
                 fontsize=11, color=INK, loc="left", pad=10)

    note = ("Bars: own_penalty_pts, A1_did_penalty_vs_frontier.csv.\n"
            "Whiskers: 95% CI, penalty \u00b1 1.96 \u00d7 banked SE from "
            "A3_heterogeneity.csv, normal approximation.\n"
            "Dashed line: Opus 4.6 penalty, 2.38 points. "
            "All models evaluated 4-bit on the same 2,057-item bench.")
    fig.text(0.012, 0.012, note, fontsize=7.2, color=INK_MUTED, va="bottom")

    fig.tight_layout(rect=(0, 0.13, 1, 1))
    fig.savefig(OUT_PNG, dpi=300, facecolor=SURFACE)
    fig.savefig(OUT_PDF, facecolor=SURFACE)
    plt.close(fig)

    import os
    for path in (OUT_PNG, OUT_PDF):
        print(path, os.path.getsize(path), "bytes")


if __name__ == "__main__":
    main()
