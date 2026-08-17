# fig_F4_6.py
# Figure F4.6: mean BIRD gain by difficulty band, English adapter. Three bars
# with a zero line, mean taken across all six models. Split out of fig_F4_5
# so each figure carries one message.
# Reads ONLY banked files by absolute path. Deterministic, no network, no interactivity.
# Panel text uses no em dashes.

import matplotlib

matplotlib.use("Agg")

import matplotlib.pyplot as plt
import pandas as pd
import os
REPO = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", ".."))

A5D_PATH = os.path.join(REPO, "results", "stats", "A5_bird_by_difficulty.csv")
OUT_PNG = os.path.join(REPO, "results", "figures", "fig_F4_6.png")
OUT_PDF = os.path.join(REPO, "results", "figures", "fig_F4_6.pdf")

MODEL_ORDER = [
    "gemma3_4b",
    "gemma3_12b",
    "qwen35_4b",
    "qwen35_9b",
    "ministral3_3b",
    "ministral3_8b",
]
BANDS = ["simple", "moderate", "challenging"]

# Colours: one blue hue, stepped light to dark (validated ordinal ramp,
# colourblind-safe by construction, greyscale-distinct by lightness).
BLUE_LIGHT = "#86b6ef"
BLUE_MID = "#2a78d6"
BLUE_DARK = "#104281"
INK = "#0b0b0b"
INK_2 = "#52514e"
MUTED = "#898781"
GRID = "#e1e0d9"
BASELINE = "#c3c2b7"

a5d = pd.read_csv(A5D_PATH)

missing = [m for m in MODEL_ORDER if m not in set(a5d["model"])]
if missing:
    raise SystemExit(f"A5D missing models: {missing}")
assert len(a5d) == len(MODEL_ORDER) * len(BANDS), (
    f"expected {len(MODEL_ORDER) * len(BANDS)} rows, got {len(a5d)}"
)

band_mean = {}
band_n = {}
for band in BANDS:
    rows = a5d.loc[a5d["band"] == band]
    assert len(rows) == len(MODEL_ORDER), f"band {band}: {len(rows)} rows"
    band_mean[band] = float(rows["bird_gain_pts"].mean())
    n_vals = set(int(n) for n in rows["n"])
    assert len(n_vals) == 1, f"band {band}: inconsistent n {n_vals}"
    band_n[band] = n_vals.pop()

plt.rcParams.update(
    {
        "font.family": "sans-serif",
        "font.sans-serif": ["DejaVu Sans"],
        "font.size": 9,
        "axes.edgecolor": BASELINE,
        "axes.linewidth": 0.8,
        "axes.labelcolor": INK_2,
        "xtick.color": INK,
        "ytick.color": MUTED,
        "xtick.labelsize": 9,
        "ytick.labelsize": 8.5,
        "svg.hashsalt": "fig_F4_6",
    }
)

fig, ax = plt.subplots(figsize=(4.8, 3.9))
fig.subplots_adjust(left=0.16, right=0.96, top=0.94, bottom=0.26)

band_colors = {"simple": BLUE_LIGHT, "moderate": BLUE_MID, "challenging": BLUE_DARK}
x = list(range(len(BANDS)))
vals = [band_mean[b] for b in BANDS]

ax.grid(axis="y", color=GRID, linewidth=0.7, zorder=0)
ax.axhline(0, color=MUTED, linewidth=1.0, zorder=2)
ax.bar(
    x,
    vals,
    width=0.56,
    color=[band_colors[b] for b in BANDS],
    edgecolor="white",
    linewidth=0.6,
    zorder=3,
)
for xi, v in zip(x, vals):
    off = 0.35 if v >= 0 else -0.35
    va = "bottom" if v >= 0 else "top"
    ax.text(xi, v + off, f"{v:+.2f}", ha="center", va=va, fontsize=8.5, color=INK)

ax.set_xticks(x)
ax.set_xticklabels([f"{b}\n(n={band_n[b]})" for b in BANDS])
ax.set_ylim(-6, 8)
ax.set_yticks([-6, -4, -2, 0, 2, 4, 6, 8])
ax.set_ylabel("Mean BIRD gain, accuracy points")
for spine in ("top", "right"):
    ax.spines[spine].set_visible(False)
ax.tick_params(axis="x", length=0)

fig.text(
    0.16,
    0.075,
    "Mean of all six models, English adapter minus base, including the two\n"
    "Ministral vendor-template rows, see Table 3.8. BIRD n=500.",
    fontsize=7.5,
    color=INK_2,
    ha="left",
)
fig.text(
    0.16,
    0.02,
    "Source: A5_bird_by_difficulty.csv.",
    fontsize=7.5,
    color=INK_2,
    ha="left",
)

fig.savefig(OUT_PNG, dpi=300)
fig.savefig(OUT_PDF)
print("wrote", OUT_PNG)
print("wrote", OUT_PDF)
