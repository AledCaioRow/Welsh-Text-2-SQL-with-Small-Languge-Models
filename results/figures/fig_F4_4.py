# fig_F4_4.py
# Figure F4.4: cross-lingual transfer on Spider, one panel. One group per model,
# two dumbbell rows per group: the upper row (full colour) is the Welsh test,
# the lower row (lighter) is the English test. Each row joins the Welsh adapter
# and the English adapter, so the row length is the cost of training in the
# other language. Message: a Welsh-trained model holds its English, an
# English-trained one gains little in Welsh.
# Reads ONLY the banked Spider board. Deterministic, no network.
# Style: colourblind-safe palette (validated), shape carries adapter identity
# so the figure survives greyscale print. No em dashes anywhere.

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.lines import Line2D
import pandas as pd
import os
REPO = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", ".."))

BOARD = os.path.join(REPO, "results", "results_summary_all.csv")
OUT_PNG = os.path.join(REPO, "results", "figures", "fig_F4_4.png")
OUT_PDF = os.path.join(REPO, "results", "figures", "fig_F4_4.pdf")

# Colours: reference dataviz palette, slots 1 and 2 (validated: all checks pass,
# worst-pair CVD dE 24.7, contrast >= 3:1 on light surface). Lighter tints of
# the same two hues carry the English test rows; shape still separates adapters.
C_WELSH = "#2a78d6"      # Welsh adapter, filled circle
C_ENG = "#eb6834"        # English adapter, filled square
C_WELSH_LT = "#86b6ef"   # Welsh adapter on the English test row
C_ENG_LT = "#f4a983"     # English adapter on the English test row
C_CONN = "#b9b8b0"       # connector, Welsh test row
C_CONN_LT = "#d6d5cd"    # connector, English test row
C_GRID = "#e1e0d9"
C_AXIS = "#c3c2b7"
C_INK = "#0b0b0b"
C_INK2 = "#52514e"
C_MUTED = "#898781"

# Board run_name stems per model. Adapter rows are <stem>_<train>_full_lf_<evalcond>.
MODELS = [
    # (display name, base stem, adapter stem, daggered)
    ("Gemma 3 4B", "unsloth_gemma-3-4b-it", "gemma-3-4b-it", False),
    ("Gemma 3 12B", "unsloth_gemma-3-12b-it", "gemma-3-12b-it", False),
    ("Qwen3.5 4B", "unsloth_Qwen3.5-4B", "Qwen3.5-4B", False),
    ("Qwen3.5 9B", "unsloth_Qwen3.5-9B", "Qwen3.5-9B", False),
    ("Ministral 3 3B", "unsloth_Ministral-3-3B-Instruct-2512",
     "Ministral-3-3B-Instruct-2512", True),
    ("Ministral 3 8B", "unsloth_Ministral-3-8B-Instruct-2512",
     "Ministral-3-8B-Instruct-2512", True),
]

df = pd.read_csv(BOARD)
assert len(df) == 36, f"expected 36 board rows, got {len(df)}"


def acc(run_name):
    rows = df.loc[df["run_name"] == run_name, "execution_accuracy"]
    assert len(rows) == 1, f"run_name not unique or missing: {run_name} ({len(rows)} rows)"
    v = float(rows.iloc[0])
    assert 0.0 <= v <= 1.0, f"accuracy out of range for {run_name}: {v}"
    return v


def model_values(ad_stem):
    return {
        "wad_cy": acc(f"{ad_stem}_welsh_full_lf_welsh"),
        "ead_cy": acc(f"{ad_stem}_english_full_lf_welsh"),
        "wad_en": acc(f"{ad_stem}_welsh_full_lf_english"),
        "ead_en": acc(f"{ad_stem}_english_full_lf_english"),
    }


plt.rcParams.update({
    "font.family": "sans-serif",
    "font.sans-serif": ["DejaVu Sans"],
    "svg.hashsalt": "fig_F4_4",
})

fig, ax = plt.subplots(figsize=(6.7, 4.9), dpi=300)

# Vertical layout: one group per model, Welsh test row above English test row.
GROUP_STEP = 1.0
ROW_OFF = 0.17
centres = [(len(MODELS) - 1 - i) * GROUP_STEP for i in range(len(MODELS))]

ax.set_axisbelow(True)
ax.grid(axis="x", color=C_GRID, linewidth=0.8, linestyle="-")
for side in ("top", "right", "left"):
    ax.spines[side].set_visible(False)
ax.spines["bottom"].set_color(C_AXIS)
ax.spines["bottom"].set_linewidth(0.8)
ax.tick_params(axis="x", colors=C_MUTED, labelcolor=C_INK2, labelsize=8.5,
               width=0.8, length=3)
ax.tick_params(axis="y", length=0, labelcolor=C_INK, labelsize=9)

for (title, base_stem, ad_stem, dagger), yc in zip(MODELS, centres):
    v = model_values(ad_stem)

    # Welsh test row, full colour.
    y_cy = yc + ROW_OFF
    ax.plot([v["ead_cy"], v["wad_cy"]], [y_cy, y_cy],
            color=C_CONN, linewidth=1.8, zorder=2, solid_capstyle="butt")
    ax.plot(v["wad_cy"], y_cy, marker="o", markersize=7.5,
            markerfacecolor=C_WELSH, markeredgecolor="white",
            markeredgewidth=1.2, linestyle="none", zorder=4)
    ax.plot(v["ead_cy"], y_cy, marker="s", markersize=6.8,
            markerfacecolor=C_ENG, markeredgecolor="white",
            markeredgewidth=1.2, linestyle="none", zorder=4)

    # English test row, lighter pair.
    y_en = yc - ROW_OFF
    ax.plot([min(v["ead_en"], v["wad_en"]), max(v["ead_en"], v["wad_en"])],
            [y_en, y_en],
            color=C_CONN_LT, linewidth=1.6, zorder=2, solid_capstyle="butt")
    ax.plot(v["wad_en"], y_en, marker="o", markersize=6.5,
            markerfacecolor=C_WELSH_LT, markeredgecolor="white",
            markeredgewidth=1.1, linestyle="none", zorder=3)
    ax.plot(v["ead_en"], y_en, marker="s", markersize=5.9,
            markerfacecolor=C_ENG_LT, markeredgecolor="white",
            markeredgewidth=1.1, linestyle="none", zorder=3)

# Direct row labels on the top group only.
top = model_values(MODELS[0][2])
y_top = centres[0]
ax.text(max(top["wad_cy"], top["ead_cy"]) + 0.012, y_top + ROW_OFF,
        "Welsh test", ha="left", va="center", fontsize=8, color=C_INK2)
ax.text(max(top["wad_en"], top["ead_en"]) + 0.012, y_top - ROW_OFF,
        "English test", ha="left", va="center", fontsize=8, color=C_MUTED)

ax.set_yticks(centres)
ax.set_yticklabels([t + (" \u2020" if d else "") for t, _, _, d in MODELS])
ax.set_xlim(0.40, 0.84)
ax.set_xticks([0.40, 0.50, 0.60, 0.70, 0.80])
ax.set_ylim(-0.55, centres[0] + 0.62)
ax.set_xlabel("Execution accuracy", fontsize=8.5, color=C_INK2)

legend_handles = [
    Line2D([], [], marker="o", linestyle="none", markersize=7.5,
           markerfacecolor=C_WELSH, markeredgecolor="white",
           markeredgewidth=1.2, label="Welsh adapter"),
    Line2D([], [], marker="s", linestyle="none", markersize=6.8,
           markerfacecolor=C_ENG, markeredgecolor="white",
           markeredgewidth=1.2, label="English adapter"),
]
fig.legend(handles=legend_handles, loc="upper center", ncol=2, frameon=False,
           fontsize=8.5, bbox_to_anchor=(0.5, 1.0), handletextpad=0.4,
           columnspacing=1.6)

fig.text(0.01, 0.045,
         "\u2020 Ministral vendor-template rows, see Table 3.8. "
         "Row length is the gap between the two adapters on that test.",
         fontsize=7, color=C_INK2, ha="left")
fig.text(0.01, 0.012,
         "Spider test bench, n = 2,057. Source: results_summary_all.csv.",
         fontsize=7, color=C_INK2, ha="left")

fig.subplots_adjust(left=0.155, right=0.975, top=0.92, bottom=0.175)

fig.savefig(OUT_PNG, dpi=300, facecolor="white")
fig.savefig(OUT_PDF, facecolor="white")
print("wrote", OUT_PNG)
print("wrote", OUT_PDF)
