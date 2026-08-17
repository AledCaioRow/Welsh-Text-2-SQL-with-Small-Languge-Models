# fig_F4_5.py
# Figure F4.5: Spider English gain against BIRD English gain, six models, one panel,
# zero line. The difficulty split moved to fig_F4_6.py so each figure carries one message.
# Reads ONLY banked files by absolute path. Deterministic, no network, no interactivity.
# Panel text uses no em dashes.

import matplotlib

matplotlib.use("Agg")

import matplotlib.pyplot as plt
import pandas as pd
import os
REPO = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", ".."))

A5_PATH = os.path.join(REPO, "results", "stats", "A5_bird_vs_spider_gain.csv")
OUT_PNG = os.path.join(REPO, "results", "figures", "fig_F4_5.png")
OUT_PDF = os.path.join(REPO, "results", "figures", "fig_F4_5.pdf")

# Fixed board order, top to bottom.
MODEL_ORDER = [
    "gemma3_4b",
    "gemma3_12b",
    "qwen35_4b",
    "qwen35_9b",
    "ministral3_3b",
    "ministral3_8b",
]

# Colours: one blue hue, stepped light to dark (validated ordinal ramp,
# colourblind-safe by construction, greyscale-distinct by lightness).
BLUE_LIGHT = "#86b6ef"
BLUE_DARK = "#104281"
INK = "#0b0b0b"
INK_2 = "#52514e"
MUTED = "#898781"
GRID = "#e1e0d9"
BASELINE = "#c3c2b7"
CONNECTOR = "#b9b8b0"

a5 = pd.read_csv(A5_PATH)

missing = [m for m in MODEL_ORDER if m not in set(a5["model"])]
if missing:
    raise SystemExit(f"A5 missing models: {missing}")

a5 = a5.set_index("model").loc[MODEL_ORDER]


def display_name(model, flagged):
    return model + ("\u2020" if flagged else "")


labels = [display_name(m, bool(a5.loc[m, "flagged"])) for m in MODEL_ORDER]

plt.rcParams.update(
    {
        "font.family": "sans-serif",
        "font.sans-serif": ["DejaVu Sans"],
        "font.size": 9,
        "axes.edgecolor": BASELINE,
        "axes.linewidth": 0.8,
        "axes.labelcolor": INK_2,
        "xtick.color": MUTED,
        "ytick.color": INK,
        "xtick.labelsize": 8.5,
        "ytick.labelsize": 9,
        "svg.hashsalt": "fig_F4_5",
    }
)

fig, ax1 = plt.subplots(figsize=(6.7, 4.6))
fig.subplots_adjust(left=0.19, right=0.97, top=0.95, bottom=0.23)

y = list(range(len(MODEL_ORDER)))[::-1]  # first model at top

# Dumbbell, Spider gain vs BIRD gain, English adapter.
spider = a5["spider_gain_pts"].tolist()
bird = a5["bird_gain_pts"].tolist()

ax1.axvline(0, color=MUTED, linewidth=1.0, zorder=1)
ax1.grid(axis="x", color=GRID, linewidth=0.7, zorder=0)
for yi, s, b in zip(y, spider, bird):
    ax1.plot([b, s], [yi, yi], color=CONNECTOR, linewidth=1.6, zorder=2)
ax1.scatter(
    spider,
    y,
    s=64,
    marker="o",
    color=BLUE_DARK,
    edgecolors="white",
    linewidths=0.8,
    zorder=3,
    label="Spider gain (own benchmark)",
)
ax1.scatter(
    bird,
    y,
    s=64,
    marker="D",
    color=BLUE_LIGHT,
    edgecolors=BLUE_DARK,
    linewidths=0.9,
    zorder=3,
    label="BIRD gain (transfer)",
)
for yi, s, b in zip(y, spider, bird):
    ax1.annotate(
        f"{s:+.1f}",
        (s, yi),
        xytext=(0, 7),
        textcoords="offset points",
        ha="center",
        fontsize=7.5,
        color=INK,
    )
for yi, s, b in zip(y, spider, bird):
    ax1.annotate(
        f"{b:+.1f}",
        (b, yi),
        xytext=(0, -14),
        textcoords="offset points",
        ha="center",
        fontsize=7.5,
        color=INK_2,
    )

ax1.set_yticks(y)
ax1.set_yticklabels(labels)
ax1.set_xlim(-7, 28)
ax1.set_ylim(-0.7, len(MODEL_ORDER) - 0.3)
ax1.set_xlabel("Gain, accuracy points (English adapter minus base)")
ax1.legend(loc="upper right", frameon=False, fontsize=8, handletextpad=0.4)
for spine in ("top", "right"):
    ax1.spines[spine].set_visible(False)
ax1.tick_params(axis="y", length=0)

fig.text(
    0.02,
    0.055,
    "\u2020 Ministral vendor-template rows, see Table 3.8. English adapter throughout. "
    "Spider n=2057, BIRD n=500.",
    fontsize=7.5,
    color=INK_2,
    ha="left",
)
fig.text(
    0.02,
    0.02,
    "Source: A5_bird_vs_spider_gain.csv.",
    fontsize=7.5,
    color=INK_2,
    ha="left",
)

fig.savefig(OUT_PNG, dpi=300)
fig.savefig(OUT_PDF)
print("wrote", OUT_PNG)
print("wrote", OUT_PDF)
