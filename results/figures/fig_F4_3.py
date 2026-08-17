"""Figure F4.3: fine-tune recovery slopegraph, base to tuned, Welsh and English panels.

Reads ONLY banked files:
  results_summary_all.csv       (Spider board, base and same-condition adapter rows)
  results_summary_frontier.csv  (Opus 4.6 reference lines)
Writes fig_F4_3.png (300 dpi) and fig_F4_3.pdf next to this script.
Deterministic, no network, no interactivity. No em dashes in any text.
"""

import os
import time

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.lines import Line2D
import pandas as pd
import os
REPO = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", ".."))

BOARD = os.path.join(REPO, "results", "results_summary_all.csv")
FRONT = os.path.join(REPO, "results", "opus", "results_summary_frontier.csv")
OUT_DIR = os.path.join(REPO, "results", "figures")
OUT_PNG = os.path.join(OUT_DIR, "fig_F4_3.png")
OUT_PDF = os.path.join(OUT_DIR, "fig_F4_3.pdf")

# Colour and ink tokens (validated palette, light mode; aqua relief = direct labels)
C_GEMMA = "#2a78d6"   # blue
C_QWEN = "#eb6834"    # orange
C_MIN = "#1baf7a"     # aqua
INK = "#0b0b0b"
INK2 = "#52514e"
MUTED = "#898781"
GRID = "#e1e0d9"
BASELINE = "#c3c2b7"
SURFACE = "#ffffff"

MODELS = [
    # key, display, family colour, dashed (ministral contamination), large size flag
    ("gemma3_4b", "gemma3 4b", C_GEMMA, False, False),
    ("gemma3_12b", "gemma3 12b", C_GEMMA, False, True),
    ("qwen35_4b", "qwen3.5 4b", C_QWEN, False, False),
    ("qwen35_9b", "qwen3.5 9b", C_QWEN, False, True),
    ("ministral3_3b", "ministral3 3b\u2020", C_MIN, True, False),
    ("ministral3_8b", "ministral3 8b\u2020", C_MIN, True, True),
]

BASE_KEY = {
    "unsloth/gemma-3-4b-it": "gemma3_4b",
    "unsloth/gemma-3-12b-it": "gemma3_12b",
    "unsloth/qwen3.5-4b": "qwen35_4b",
    "unsloth/qwen3.5-9b": "qwen35_9b",
    "unsloth/ministral-3-3b-instruct-2512": "ministral3_3b",
    "unsloth/ministral-3-8b-instruct-2512": "ministral3_8b",
}


def read_csv_retry(path, tries=6, wait=5.0):
    """Google Drive streams files; retry before concluding anything is missing."""
    last_err = None
    for attempt in range(tries):
        try:
            df = pd.read_csv(path, dtype=str)
            if len(df) > 0:
                return df
            last_err = ValueError(f"empty read: {path}")
        except (FileNotFoundError, PermissionError, OSError) as exc:
            last_err = exc
        time.sleep(wait)
    raise RuntimeError(f"could not read {path} after {tries} attempts") from last_err


def spread_labels(values, gap, lo, hi):
    """Return label y positions at least gap apart, order preserved, clipped to [lo, hi]."""
    order = sorted(range(len(values)), key=lambda i: values[i])
    adj = [values[i] for i in order]
    for i in range(1, len(adj)):
        adj[i] = max(adj[i], adj[i - 1] + gap)
    if adj and adj[-1] > hi:
        adj[-1] = hi
        for i in range(len(adj) - 2, -1, -1):
            adj[i] = min(adj[i], adj[i + 1] - gap)
    if adj and adj[0] < lo:
        adj[0] = lo
        for i in range(1, len(adj)):
            adj[i] = max(adj[i], adj[i - 1] + gap)
    out = [0.0] * len(values)
    for pos, idx in enumerate(order):
        out[idx] = adj[pos]
    return out


def fmt(v):
    return f"{v:.3f}"[1:]  # .341 style


def main():
    board = read_csv_retry(BOARD)
    front = read_csv_retry(FRONT)

    board["key"] = board["base_model"].str.lower().map(BASE_KEY)
    board["execution_accuracy"] = board["execution_accuracy"].astype(float)

    base = {}    # (key, lang) -> acc, from base rows
    tuned = {}   # (key, lang) -> acc, from same-condition adapter rows
    for _, row in board.iterrows():
        key = row["key"]
        if key is None or (isinstance(key, float) and pd.isna(key)):
            continue
        lang = row["condition"]
        if row["is_finetune"] == "False":
            base[(key, lang)] = row["execution_accuracy"]
        elif row["is_finetune"] == "True" and row["train_condition"] == lang:
            tuned[(key, lang)] = row["execution_accuracy"]

    for key, *_ in MODELS:
        for lang in ("welsh", "english"):
            assert (key, lang) in base, f"missing base row: {key} {lang}"
            assert (key, lang) in tuned, f"missing tuned row: {key} {lang}"
            assert 0.0 < base[(key, lang)] < 1.0
            assert 0.0 < tuned[(key, lang)] < 1.0

    fr = front.set_index("run")
    opus_cy = float(fr.loc["opus46_nothink_spider2057_cy", "execution_accuracy"])
    opus_en = float(fr.loc["opus46_nothink_spider2057_en", "execution_accuracy"])

    plt.rcParams.update({
        "font.family": "sans-serif",
        "font.sans-serif": ["DejaVu Sans"],
        "text.color": INK2,
        "axes.edgecolor": BASELINE,
        "xtick.color": INK2,
        "ytick.color": MUTED,
        "pdf.fonttype": 42,
    })

    fig, axes = plt.subplots(1, 2, figsize=(12.6, 6.6), sharey=True)
    fig.patch.set_facecolor(SURFACE)

    panels = [
        (axes[0], "welsh", "Welsh", "Welsh adapter", opus_cy),
        (axes[1], "english", "English", "English adapter", opus_en),
    ]

    ylo, yhi = 0.30, 0.86
    label_gap = 0.017

    for ax, lang, panel_title, tuned_name, opus_val in panels:
        ax.set_facecolor(SURFACE)
        ax.set_xlim(-0.72, 1.72)
        ax.set_ylim(ylo, yhi)
        ax.set_yticks([0.3, 0.4, 0.5, 0.6, 0.7, 0.8])
        ax.set_yticklabels([f"{t:.1f}" for t in [0.3, 0.4, 0.5, 0.6, 0.7, 0.8]], fontsize=9)
        for t in [0.3, 0.4, 0.5, 0.6, 0.7, 0.8]:
            ax.axhline(t, color=GRID, lw=0.8, zorder=1)
        for spine in ("top", "right", "left"):
            ax.spines[spine].set_visible(False)
        ax.spines["bottom"].set_color(BASELINE)
        ax.tick_params(axis="y", length=0)
        ax.tick_params(axis="x", length=0, pad=8)
        ax.set_xticks([0, 1])
        ax.set_xticklabels(["Base", tuned_name], fontsize=10.5, color=INK)

        # Opus reference line, clipped short of the label margins
        ax.plot([-0.18, 1.18], [opus_val, opus_val], color=MUTED, lw=1.5,
                ls=(0, (1.6, 1.6)), zorder=2)
        ax.text(0.5, opus_val + 0.008, f"Opus 4.6 base  {fmt(opus_val)}",
                ha="center", va="bottom", fontsize=8.5, color=MUTED, zorder=2)

        b_vals = [base[(k, lang)] for k, *_ in MODELS]
        t_vals = [tuned[(k, lang)] for k, *_ in MODELS]
        b_lab = spread_labels(b_vals, label_gap, ylo + 0.006, yhi - 0.006)
        t_lab = spread_labels(t_vals, label_gap, ylo + 0.006, yhi - 0.006)

        for i, (key, disp, colour, dashed, large) in enumerate(MODELS):
            b, t = b_vals[i], t_vals[i]
            lw = 2.6 if large else 1.8
            ls = (0, (5, 2.4)) if dashed else "-"
            ax.plot([0, 1], [b, t], color=colour, lw=lw, ls=ls,
                    solid_capstyle="round", dash_capstyle="round", zorder=3)
            if large:
                mkw = dict(marker="o", ms=7, mfc=colour, mec=SURFACE, mew=1.4)
            else:
                mkw = dict(marker="o", ms=6.5, mfc=SURFACE, mec=colour, mew=1.6)
            ax.plot([0], [b], zorder=4, ls="none", **mkw)
            ax.plot([1], [t], zorder=4, ls="none", **mkw)

            # left label, leader line if displaced
            if abs(b_lab[i] - b) > 0.004:
                ax.plot([-0.03, -0.085], [b, b_lab[i]], color=MUTED, lw=0.7, zorder=2)
            ax.text(-0.105, b_lab[i], f"{disp}  {fmt(b)}", ha="right", va="center",
                    fontsize=8.5, color=INK2, zorder=5)
            # right label, leader line if displaced
            if abs(t_lab[i] - t) > 0.004:
                ax.plot([1.03, 1.085], [t, t_lab[i]], color=MUTED, lw=0.7, zorder=2)
            ax.text(1.105, t_lab[i], f"{fmt(t)}  {disp}", ha="left", va="center",
                    fontsize=8.5, color=INK2, zorder=5)

        ax.set_title(panel_title, fontsize=12, color=INK, fontweight="bold", pad=14)

    axes[0].set_ylabel("Execution accuracy", fontsize=10, color=INK2)

    fig.suptitle("Fine-tune recovery on Spider: execution accuracy, base to tuned",
                 x=0.055, y=0.975, ha="left", fontsize=13.5, color=INK, fontweight="bold")
    fig.text(0.055, 0.936,
             "Same-condition adapters, 2,057 items per run. "
             "Thick lines mark the larger model in each family.",
             ha="left", fontsize=9.5, color=INK2)

    handles = [
        Line2D([], [], color=C_GEMMA, lw=2.2, label="gemma3"),
        Line2D([], [], color=C_QWEN, lw=2.2, label="qwen3.5"),
        Line2D([], [], color=C_MIN, lw=2.2, ls=(0, (5, 2.4)), label="ministral3 \u2020"),
        Line2D([], [], color=MUTED, lw=1.5, ls=(0, (1.6, 1.6)), label="Opus 4.6 base"),
    ]
    fig.legend(handles=handles, loc="upper right", bbox_to_anchor=(0.985, 0.945),
               ncol=4, frameon=False, fontsize=9, handlelength=2.4)

    fig.text(0.055, 0.018,
             "\u2020 Ministral vendor-template rows, see Table 3.8.  "
             "Sources: v2/results/results_summary_all.csv and "
             "v2/results/frontier/results_summary_frontier.csv.",
             ha="left", fontsize=7.5, color=MUTED)

    fig.subplots_adjust(left=0.055, right=0.985, top=0.855, bottom=0.10, wspace=0.08)

    fig.savefig(OUT_PNG, dpi=300, facecolor=SURFACE)
    fig.savefig(OUT_PDF, facecolor=SURFACE)
    plt.close(fig)
    print("wrote", OUT_PNG)
    print("wrote", OUT_PDF)


if __name__ == "__main__":
    main()
