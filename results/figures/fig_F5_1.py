# fig_F5_1.py
# Figure F5.1: the two ladders. Welsh execution accuracy on Spider for six local
# models, base and fine-tuned (Welsh adapter), drawn as a slopegraph between two
# vertical rails, with the Opus 4.6 Welsh reference line.
# Reads ONLY banked files by absolute path. Deterministic, no network, no interactivity.
# Outputs: fig_F5_1.png (300 dpi) and fig_F5_1.pdf beside this script.

import csv
import os

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt
import os
REPO = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", ".."))

BOARD = os.path.join(REPO, "results", "results_summary_all.csv")
FRONT = os.path.join(REPO, "results", "opus", "results_summary_frontier.csv")
OUT_DIR = os.path.join(REPO, "results", "figures")
OUT_PNG = os.path.join(OUT_DIR, "fig_F5_1.png")
OUT_PDF = os.path.join(OUT_DIR, "fig_F5_1.pdf")

# Model spec: key substring of base_model (lowercased), display name, family, size rank.
MODELS = [
    ("gemma-3-4b", "Gemma 3 4B", "gemma3", "small"),
    ("gemma-3-12b", "Gemma 3 12B", "gemma3", "large"),
    ("qwen3.5-4b", "Qwen3.5 4B", "qwen35", "small"),
    ("qwen3.5-9b", "Qwen3.5 9B", "qwen35", "large"),
    ("ministral-3-3b", "Ministral 3 3B", "ministral3", "small"),
    ("ministral-3-8b", "Ministral 3 8B", "ministral3", "large"),
]
DAGGERED = {"ministral-3-3b", "ministral-3-8b"}  # adapter rows only; base rows clean

# Colour and ink tokens (validated palette, light mode, first three categorical slots).
FAMILY_COLOUR = {"gemma3": "#2a78d6", "qwen35": "#eb6834", "ministral3": "#1baf7a"}
FAMILY_STYLE = {"gemma3": "solid", "qwen35": (0, (5, 2)), "ministral3": (0, (5, 1.5, 1, 1.5))}
INK = "#0b0b0b"
INK2 = "#52514e"
MUTED = "#898781"
HAIRLINE = "#e1e0d9"
SURFACE = "#ffffff"


def read_rows(path):
    with open(path, newline="", encoding="utf-8-sig") as f:
        return list(csv.DictReader(f))


board = read_rows(BOARD)
front = read_rows(FRONT)

base_cy = {}
tuned_cy = {}
for row in board:
    bm = row["base_model"].lower()
    for key, _, _, _ in MODELS:
        if key in bm:
            acc = float(row["execution_accuracy"])
            if row["condition"] == "welsh" and row["is_finetune"] == "False":
                base_cy[key] = acc
            elif (
                row["condition"] == "welsh"
                and row["is_finetune"] == "True"
                and row["train_condition"] == "welsh"
            ):
                tuned_cy[key] = acc

assert len(base_cy) == 6, f"expected 6 base welsh rows, got {sorted(base_cy)}"
assert len(tuned_cy) == 6, f"expected 6 tuned welsh rows, got {sorted(tuned_cy)}"

opus_cy = None
for row in front:
    if row["run"] == "opus46_nothink_spider2057_cy":
        opus_cy = float(row["execution_accuracy"])
assert opus_cy is not None, "Opus Welsh row missing from frontier board"
assert all(0.0 <= v <= 1.0 for v in list(base_cy.values()) + list(tuned_cy.values()) + [opus_cy])


def spread(values, min_gap, lo, hi):
    """Return label y positions with a minimum vertical gap, kept inside [lo, hi]."""
    order = sorted(range(len(values)), key=lambda i: values[i])
    pos = [0.0] * len(values)
    prev = lo - min_gap
    for i in order:
        pos[i] = max(values[i], prev + min_gap)
        prev = pos[i]
    # If the stack ran past the top, push it back down.
    top = max(pos)
    if top > hi:
        excess = top - hi
        prev = hi + min_gap
        for i in reversed(order):
            pos[i] = min(pos[i] - excess, prev - min_gap)
            prev = pos[i]
            excess = 0.0
    return pos


plt.rcParams.update(
    {
        "font.family": "DejaVu Sans",
        "text.color": INK,
        "axes.edgecolor": HAIRLINE,
        "xtick.color": INK2,
        "ytick.color": MUTED,
        "pdf.fonttype": 42,
        "svg.fonttype": "none",
    }
)

fig, ax = plt.subplots(figsize=(6.5, 5.4))
fig.patch.set_facecolor(SURFACE)
ax.set_facecolor(SURFACE)

Y_LO, Y_HI = 0.30, 0.82
X_BASE, X_TUNED = 0.0, 1.0

# The two rails.
for x in (X_BASE, X_TUNED):
    ax.plot([x, x], [Y_LO, Y_HI], color=HAIRLINE, linewidth=1.0, zorder=1)

# Opus reference line.
ax.plot(
    [X_BASE - 0.14, X_TUNED + 0.05],
    [opus_cy, opus_cy],
    color=INK,
    linewidth=1.1,
    linestyle=(0, (1, 2)),
    zorder=2,
)
ax.text(
    0.5,
    opus_cy + 0.008,
    f"Opus 4.6, Welsh {opus_cy:.3f}",
    ha="center",
    va="bottom",
    fontsize=8.5,
    color=INK,
)

# Slopes and markers.
for key, name, family, size in MODELS:
    colour = FAMILY_COLOUR[family]
    b, t = base_cy[key], tuned_cy[key]
    ax.plot(
        [X_BASE, X_TUNED],
        [b, t],
        color=colour,
        linewidth=2.0,
        linestyle=FAMILY_STYLE[family],
        solid_capstyle="round",
        dash_capstyle="round",
        zorder=3,
    )
    for x, y in ((X_BASE, b), (X_TUNED, t)):
        # Surface ring under the marker so crossings stay legible.
        ax.plot([x], [y], marker="o", markersize=9.5, color=SURFACE, zorder=4)
        if size == "large":
            ax.plot([x], [y], marker="o", markersize=7, color=colour, zorder=5)
        else:
            ax.plot(
                [x],
                [y],
                marker="o",
                markersize=7,
                markerfacecolor=SURFACE,
                markeredgecolor=colour,
                markeredgewidth=1.8,
                zorder=5,
            )

# Direct labels, de-collided, with leader lines when displaced.
MIN_GAP = 0.017
left_vals = [base_cy[k] for k, _, _, _ in MODELS]
right_vals = [tuned_cy[k] for k, _, _, _ in MODELS]
left_pos = spread(left_vals, MIN_GAP, Y_LO, Y_HI)
right_pos = spread(right_vals, MIN_GAP, Y_LO, Y_HI)

for i, (key, name, family, size) in enumerate(MODELS):
    b, t = left_vals[i], right_vals[i]
    lb, rb = left_pos[i], right_pos[i]
    dagger = "\u2020" if key in DAGGERED else ""
    ax.text(
        X_BASE - 0.07,
        lb,
        f"{name}  {b:.3f}",
        ha="right",
        va="center",
        fontsize=8,
        color=INK2,
    )
    ax.text(
        X_TUNED + 0.07,
        rb,
        f"{t:.3f}  {name}{dagger}",
        ha="left",
        va="center",
        fontsize=8,
        color=INK2,
    )
    for x0, x1, y_pt, y_lab in (
        (X_BASE - 0.06, X_BASE - 0.02, b, lb),
        (X_TUNED + 0.02, X_TUNED + 0.06, t, rb),
    ):
        if abs(y_lab - y_pt) > 0.008:
            ax.plot([x0, x1], [y_lab, y_pt], color=MUTED, linewidth=0.6, zorder=2)

# Axes chrome.
ax.set_xlim(-0.92, 1.92)
ax.set_ylim(Y_LO, Y_HI)
ax.set_xticks([X_BASE, X_TUNED])
ax.set_xticklabels(["Base", "Fine-tuned (Welsh adapter)"], fontsize=9, color=INK)
ax.set_yticks([0.3, 0.4, 0.5, 0.6, 0.7, 0.8])
ax.tick_params(axis="y", labelsize=7.5, length=3, width=0.8)
ax.tick_params(axis="x", length=0)
for side in ("top", "right", "bottom"):
    ax.spines[side].set_visible(False)
ax.spines["left"].set_linewidth(0.8)
ax.set_ylabel("Execution accuracy, Welsh test set", fontsize=8.5, color=INK2)

ax.set_title(
    "Welsh execution accuracy on Spider: base and fine-tuned",
    fontsize=11,
    color=INK,
    pad=14,
    loc="left",
)

fig.text(
    0.06,
    0.045,
    "\u2020 Ministral vendor-template adapter rows, see Table 3.8. Base rows are clean.",
    fontsize=7,
    color=MUTED,
)
fig.text(
    0.06,
    0.018,
    "Source: v2\\results\\results_summary_all.csv (n = 2057) and "
    "v2\\results\\frontier\\results_summary_frontier.csv.",
    fontsize=7,
    color=MUTED,
)

fig.subplots_adjust(left=0.10, right=0.97, top=0.92, bottom=0.13)
fig.savefig(OUT_PNG, dpi=300, facecolor=SURFACE)
fig.savefig(OUT_PDF, facecolor=SURFACE)
print("wrote", OUT_PNG)
print("wrote", OUT_PDF)
