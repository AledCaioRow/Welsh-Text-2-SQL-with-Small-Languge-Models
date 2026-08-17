# fig_F4_2.py
# Figure F4.2: mean base execution accuracy by Spider hardness bucket,
# English vs Welsh questions, six base models, bucket counts in axis labels.
# Reads ONLY banked per-run summary JSONs (base runs). Deterministic, no network.
# Whiskers on the per-bucket gap are omitted: per-bucket gap intervals are not
# banked in v2\analysis. Per-model dots show the banked spread instead.
# No em dashes anywhere in this file or in the rendered figure.

import json
import os
import time

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import Patch
from matplotlib.lines import Line2D
import os
REPO = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", ".."))

RESULTS_EN = os.path.join(REPO, "results", "english")
RESULTS_CY = os.path.join(REPO, "results", "welsh")
OUT_DIR = os.path.join(REPO, "results", "figures")
OUT_PNG = os.path.join(OUT_DIR, "fig_F4_2.png")
OUT_PDF = os.path.join(OUT_DIR, "fig_F4_2.pdf")

# Base runs only (is_finetune false, unsloth 4bit stack). Fixed order: model grid order.
MODELS = [
    "gemma-3-4b-it",
    "gemma-3-12b-it",
    "Qwen3.5-4B",
    "Qwen3.5-9B",
    "Ministral-3-3B-Instruct-2512",
    "Ministral-3-8B-Instruct-2512",
]

BUCKETS = ["easy", "medium", "hard", "extra"]
BUCKET_LABELS = {"easy": "Easy", "medium": "Medium", "hard": "Hard", "extra": "Extra"}

# Reference palette, categorical slots 1 and 2 (validated: all six checks pass,
# CVD worst pair dE 24.7, normal vision 33.6, both >= 3:1 on the light surface).
COL_EN = "#2a78d6"   # slot 1 blue, English questions
COL_CY = "#eb6834"   # slot 2 orange, Welsh questions
COL_CY_INK = "#a33f14"  # darker step of the orange ramp, tone on tone hatch ink
INK = "#0b0b0b"
INK_2 = "#52514e"
MUTED = "#898781"
GRID = "#e1e0d9"
BASELINE = "#c3c2b7"
SURFACE = "#ffffff"


def load_json_retry(path, attempts=5, wait_s=6):
    """Google Drive streams files; retry before concluding anything is missing."""
    last_err = None
    for i in range(attempts):
        try:
            with open(path, "r", encoding="utf-8") as f:
                return json.load(f)
        except (OSError, json.JSONDecodeError) as e:
            last_err = e
            time.sleep(wait_s)
    raise RuntimeError(f"Could not read banked file after {attempts} attempts: {path}\n{last_err}")


def base_summary_path(folder, model, cond):
    return os.path.join(folder, f"unsloth_{model}_{cond}_4bit.summary.json")


def collect(folder, cond):
    per_model = {}
    counts_ref = None
    for m in MODELS:
        d = load_json_retry(base_summary_path(folder, m, cond))
        assert d.get("is_finetune") is False, f"not a base run: {m} {cond}"
        assert d.get("condition") == cond, f"condition mismatch: {m} {cond}"
        assert d.get("n_items") == 2057, f"n_items mismatch: {m} {cond}"
        acc = d["accuracy_by_hardness"]
        cnt = d["hardness_counts"]
        if counts_ref is None:
            counts_ref = dict(cnt)
        assert cnt == counts_ref, f"hardness_counts differ across runs: {m} {cond}"
        per_model[m] = {b: float(acc[b]) for b in BUCKETS}
    return per_model, counts_ref


def main():
    en_runs, counts_en = collect(RESULTS_EN, "english")
    cy_runs, counts_cy = collect(RESULTS_CY, "welsh")
    assert counts_en == counts_cy, "bucket counts differ between conditions"
    counts = counts_en
    assert sum(counts.values()) == 2057, "bucket counts do not sum to 2057"

    mean_en = {b: sum(en_runs[m][b] for m in MODELS) / len(MODELS) for b in BUCKETS}
    mean_cy = {b: sum(cy_runs[m][b] for m in MODELS) / len(MODELS) for b in BUCKETS}

    # Console check table (values in per cent).
    print("bucket  n     mean_EN  mean_CY  gap_pts")
    for b in BUCKETS:
        print(f"{b:<7}{counts[b]:<6}{100*mean_en[b]:>7.2f}{100*mean_cy[b]:>9.2f}"
              f"{100*(mean_en[b]-mean_cy[b]):>9.2f}")

    plt.rcParams.update({
        "font.family": "DejaVu Sans",
        "font.size": 9,
        "hatch.linewidth": 0.7,
        "svg.hashsalt": "F4.2",
    })

    fig, ax = plt.subplots(figsize=(7.5, 4.7), dpi=300)
    fig.patch.set_facecolor(SURFACE)
    ax.set_facecolor(SURFACE)

    x = list(range(len(BUCKETS)))
    bw = 0.32
    off = 0.18  # bar centres at x - off and x + off, leaving a small surface gap

    en_vals = [100 * mean_en[b] for b in BUCKETS]
    cy_vals = [100 * mean_cy[b] for b in BUCKETS]

    ax.bar([xi - off for xi in x], en_vals, width=bw, color=COL_EN,
           linewidth=0, zorder=3)
    # Welsh bars carry a 45 degree tone on tone hatch so the pair separates in
    # greyscale print without relying on hue.
    ax.bar([xi + off for xi in x], cy_vals, width=bw, color=COL_CY,
           edgecolor=COL_CY_INK, linewidth=0, hatch="///", zorder=3)

    # Per-model values as dots with a surface ring, deterministic fixed offsets.
    n_m = len(MODELS)
    jitter = [(-0.5 + (i + 0.5) / n_m) * (bw * 0.55) for i in range(n_m)]
    for xi, b in zip(x, BUCKETS):
        for i, m in enumerate(MODELS):
            ax.plot(xi - off + jitter[i], 100 * en_runs[m][b], marker="o",
                    markersize=3.4, markerfacecolor=INK_2, markeredgecolor=SURFACE,
                    markeredgewidth=0.8, linestyle="none", zorder=4)
            ax.plot(xi + off + jitter[i], 100 * cy_runs[m][b], marker="o",
                    markersize=3.4, markerfacecolor=INK_2, markeredgecolor=SURFACE,
                    markeredgewidth=0.8, linestyle="none", zorder=4)

    # Mean value labels, text in ink, never in the series colour. Anchored above
    # the topmost element of each bar group (bar cap or highest per-model dot)
    # so labels never collide with the dots.
    for xi, b in enumerate(BUCKETS):
        top_en = max(en_vals[xi], max(100 * en_runs[m][b] for m in MODELS))
        top_cy = max(cy_vals[xi], max(100 * cy_runs[m][b] for m in MODELS))
        ax.text(xi - off, top_en + 1.5, f"{en_vals[xi]:.1f}", ha="center",
                va="bottom", fontsize=8, color=INK, zorder=5)
        ax.text(xi + off, top_cy + 1.5, f"{cy_vals[xi]:.1f}", ha="center",
                va="bottom", fontsize=8, color=INK, zorder=5)
        # Per-bucket gap (EN minus CY, arithmetic on the plotted means),
        # centred over the pair and clear of both value labels.
        gap = 100 * (mean_en[b] - mean_cy[b])
        ax.text(xi, max(top_en, top_cy) + 7.0, f"gap {gap:.1f} pts",
                ha="center", va="bottom", fontsize=8.5, color=INK_2, zorder=5)

    ax.set_xticks(x)
    ax.set_xticklabels([f"{BUCKET_LABELS[b]}\n(n = {counts[b]})" for b in BUCKETS],
                       color=INK_2)
    ax.set_ylabel("Execution accuracy (per cent)", color=INK_2)
    ax.set_ylim(0, 100)
    ax.set_yticks(range(0, 101, 20))
    ax.tick_params(colors=INK_2, length=0)

    ax.yaxis.grid(True, color=GRID, linewidth=0.7, zorder=0)
    ax.set_axisbelow(True)
    for side in ("top", "right", "left"):
        ax.spines[side].set_visible(False)
    ax.spines["bottom"].set_color(BASELINE)
    ax.spines["bottom"].set_linewidth(0.9)

    ax.set_title("Base execution accuracy by Spider hardness bucket",
                 fontsize=11.5, color=INK, loc="left", pad=10)

    legend_items = [
        Patch(facecolor=COL_EN, label="English questions"),
        Patch(facecolor=COL_CY, edgecolor=COL_CY_INK, linewidth=0, hatch="///",
              label="Welsh questions"),
        Line2D([0], [0], marker="o", linestyle="none", markersize=4.5,
               markerfacecolor=INK_2, markeredgecolor=SURFACE, markeredgewidth=0.8,
               label="Per-model value"),
    ]
    ax.legend(handles=legend_items, loc="upper right", frameon=False,
              fontsize=8.5, handlelength=1.4, borderaxespad=0.2,
              labelcolor=INK_2)

    footnote = ("Bars: mean of the six base models (three families, two sizes each). "
                "Dots: the six per-model values. n = 2,057 items.\n"
                "Whiskers omitted: per-bucket gap intervals are not banked. "
                "Source: base-run summary JSONs, v2/results/english and v2/results/welsh.")
    fig.text(0.012, 0.012, footnote, ha="left", va="bottom", fontsize=7,
             color=MUTED)

    fig.tight_layout(rect=(0, 0.075, 1, 1))
    fig.savefig(OUT_PNG, dpi=300, facecolor=SURFACE)
    fig.savefig(OUT_PDF, facecolor=SURFACE)
    print(f"wrote {OUT_PNG}")
    print(f"wrote {OUT_PDF}")


if __name__ == "__main__":
    main()
