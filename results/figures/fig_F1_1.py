# fig_F1_1.py
# Figure F1.1: base Welsh penalty as a horizontal dumbbell.
# One row per model, English and Welsh execution accuracy joined by the gap,
# rows sorted ascending by Welsh score, Claude Opus 4.6 in its own row at the top.
#
# Reads ONLY banked files:
#   BOARD = v2/results/results_summary_all.csv (12 base rows used)
#   FRONT = v2/results/frontier/results_summary_frontier.csv (Spider en and cy rows)
# Writes fig_F1_1.png (300 dpi) and fig_F1_1.pdf next to this script.
# Deterministic, no network, no interactivity. No em dashes in any panel text.

import os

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
OUT_PNG = os.path.join(OUT_DIR, "fig_F1_1.png")
OUT_PDF = os.path.join(OUT_DIR, "fig_F1_1.pdf")

# Colour tokens (validated palette: blue and orange pass CVD and contrast checks).
INK = "#0b0b0b"        # primary text
INK2 = "#52514e"       # secondary text
MUTED = "#898781"      # axis labels, footnote
GRID = "#e1e0d9"       # hairline gridlines
BASELINE = "#c3c2b7"   # axis spine
CONNECT = "#9d9b94"    # dumbbell connector
EN_COLOUR = "#2a78d6"  # English, open circle
CY_COLOUR = "#eb6834"  # Welsh, filled circle
SURFACE = "#ffffff"

MODEL_NAMES = {
    "unsloth/gemma-3-4b-it": "Gemma 3 4B",
    "unsloth/gemma-3-12b-it": "Gemma 3 12B",
    "unsloth/Qwen3.5-4B": "Qwen3.5 4B",
    "unsloth/Qwen3.5-9B": "Qwen3.5 9B",
    "unsloth/Ministral-3-3B-Instruct-2512": "Ministral 3 3B",
    "unsloth/Ministral-3-8B-Instruct-2512": "Ministral 3 8B",
}

# Load the Spider board and keep the twelve base rows.
board = pd.read_csv(BOARD)
base = board[
    (board["is_finetune"].astype(str) == "False")
    & board["condition"].isin(["english", "welsh"])
]
assert len(base) == 12, f"expected 12 base rows, got {len(base)}"

rows = []
for model_id, name in MODEL_NAMES.items():
    en = base[(base["model_id"] == model_id) & (base["condition"] == "english")]
    cy = base[(base["model_id"] == model_id) & (base["condition"] == "welsh")]
    assert len(en) == 1 and len(cy) == 1, f"missing base rows for {model_id}"
    rows.append(
        {
            "name": name,
            "en": float(en["execution_accuracy"].iloc[0]),
            "cy": float(cy["execution_accuracy"].iloc[0]),
        }
    )

# Frontier reference rows.
front = pd.read_csv(FRONT)
opus_en = float(
    front.loc[front["run"] == "opus46_nothink_spider2057_en", "execution_accuracy"].iloc[0]
)
opus_cy = float(
    front.loc[front["run"] == "opus46_nothink_spider2057_cy", "execution_accuracy"].iloc[0]
)

# Sort local models ascending by Welsh score, bottom to top.
rows.sort(key=lambda r: r["cy"])

X_LO, X_HI = 0.30, 0.85
all_vals = [v for r in rows for v in (r["en"], r["cy"])] + [opus_en, opus_cy]
assert all(X_LO <= v <= X_HI for v in all_vals), "a value falls outside the 0.30 to 0.85 axis"

# Layout: locals at y = 0..5, separator, Opus in its own row at the top.
y_local = list(range(len(rows)))
y_sep = len(rows) - 0.15              # separator between the two blocks
y_opus = len(rows) + 0.6              # frontier row, separated at the top

fig, ax = plt.subplots(figsize=(7.0, 4.4))
fig.patch.set_facecolor(SURFACE)
ax.set_facecolor(SURFACE)

plt.rcParams["font.family"] = "DejaVu Sans"
plt.rcParams["axes.unicode_minus"] = False


def draw_dumbbell(y, en, cy):
    ax.plot([cy, en], [y, y], color=CONNECT, lw=2, solid_capstyle="round", zorder=2)
    # English: open circle (white fill, blue edge) so greyscale print still separates the pair.
    ax.plot(en, y, marker="o", ms=9, mfc=SURFACE, mec=EN_COLOUR, mew=2.2, zorder=4)
    # Welsh: filled orange circle with a surface ring.
    ax.plot(cy, y, marker="o", ms=9, mfc=CY_COLOUR, mec=SURFACE, mew=1.5, zorder=4)
    gap_pts = (en - cy) * 100.0
    ax.text(
        (en + cy) / 2.0,
        y + 0.24,
        f"{gap_pts:.1f} pts",
        ha="center",
        va="bottom",
        fontsize=8,
        color=INK2,
        zorder=5,
    )


for y, r in zip(y_local, rows):
    draw_dumbbell(y, r["en"], r["cy"])

# Separator between the local grid and the frontier row.
ax.axhline(y_sep, color=GRID, lw=1, zorder=1)
draw_dumbbell(y_opus, opus_en, opus_cy)

# Axes.
ax.set_xlim(X_LO, X_HI)
ax.set_ylim(-0.75, y_opus + 0.95)
ax.set_xticks([round(0.30 + 0.05 * i, 2) for i in range(12)])
ax.set_xticklabels([f"{0.30 + 0.05 * i:.2f}" for i in range(12)], fontsize=8.5)
ax.set_yticks(y_local + [y_opus])
ax.set_yticklabels([r["name"] for r in rows] + ["Claude Opus 4.6"], fontsize=10)
ax.tick_params(axis="both", length=0, colors=MUTED)
for lbl in ax.get_yticklabels():
    lbl.set_color(INK)
for lbl in ax.get_xticklabels():
    lbl.set_color(INK2)

ax.grid(axis="x", color=GRID, lw=0.8)
ax.set_axisbelow(True)
for side in ("top", "right", "left"):
    ax.spines[side].set_visible(False)
ax.spines["bottom"].set_color(BASELINE)
ax.set_xlabel("Execution accuracy", fontsize=9.5, color=INK2)

# Legend: two series, text in ink, marks carry the colour.
handles = [
    Line2D([], [], marker="o", ls="none", ms=9, mfc=CY_COLOUR, mec=SURFACE, mew=1.5,
           label="Welsh"),
    Line2D([], [], marker="o", ls="none", ms=9, mfc=SURFACE, mec=EN_COLOUR, mew=2.2,
           label="English"),
]
leg = ax.legend(
    handles=handles,
    loc="upper left",
    frameon=False,
    fontsize=9,
    ncols=2,
    handletextpad=0.4,
    columnspacing=1.2,
    borderaxespad=0.1,
)
for t in leg.get_texts():
    t.set_color(INK)

# Footnote. States the non-zero baseline. No em dashes.
fig.text(
    0.012,
    0.035,
    "Spider test bench, n = 2057 items per language. Axis begins at 0.30, not zero.",
    fontsize=7.5,
    color=MUTED,
)
fig.text(
    0.012,
    0.005,
    "Connector labels give the English minus Welsh gap in accuracy points. "
    "Claude Opus 4.6 is the frontier reference.",
    fontsize=7.5,
    color=MUTED,
)

fig.subplots_adjust(left=0.20, right=0.97, top=0.97, bottom=0.17)

fig.savefig(OUT_PNG, dpi=300, facecolor=SURFACE)
fig.savefig(OUT_PDF, facecolor=SURFACE)
plt.close(fig)

for p in (OUT_PNG, OUT_PDF):
    assert os.path.isfile(p), f"missing output {p}"
    print(p, os.path.getsize(p), "bytes")
