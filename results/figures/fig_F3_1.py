# fig_F3_1.py
# Figure F3.1: method pipeline, one column, top to bottom.
# Spider source -> two-condition split -> MT training branch (NLLB) ->
# six-model grid -> training and evaluation -> three boards -> analysis.
# Boxes and arrows only. Greyscale, colourblind safe, readable in print.
# Reads ONLY banked files by absolute path. Deterministic, no network.
# Writes fig_F3_1.png (300 dpi) and fig_F3_1.pdf next to this script.

import json
import time

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt
import pandas as pd
from matplotlib.patches import FancyArrowPatch, Rectangle
import os
REPO = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", ".."))

BOARD = os.path.join(REPO, "results", "results_summary_all.csv")
BIRDB = os.path.join(REPO, "results", "bird", "results_summary_bird.csv")
FRONT = os.path.join(REPO, "results", "opus", "results_summary_frontier.csv")
MAN = os.path.join(REPO, "results", "stats", "MANIFEST_analysis_v1.json")
OUT_PNG = os.path.join(REPO, "results", "figures", "fig_F3_1.png")
OUT_PDF = os.path.join(REPO, "results", "figures", "fig_F3_1.pdf")


def read_retry(path, reader, attempts=4, wait_s=5):
    # Google Drive streams files; a banked file can 404 briefly. Retry.
    last = None
    for i in range(attempts):
        try:
            return reader(path)
        except Exception as exc:  # noqa: BLE001
            last = exc
            time.sleep(wait_s)
    raise RuntimeError(f"failed to read banked file after {attempts} attempts: {path}") from last


board = read_retry(BOARD, pd.read_csv)
birdb = read_retry(BIRDB, pd.read_csv)
front = read_retry(FRONT, pd.read_csv)
man = read_retry(MAN, lambda p: json.load(open(p, encoding="utf-8")))

# ---- derive every number from the banked files, then assert ----
conds = set(board["condition"].str.lower())
assert conds == {"english", "welsh"}, f"expected two conditions only, got {conds}"

is_ft = board["is_finetune"].astype(str).str.lower() == "true"
n_rows_spider = len(board)
n_base = int((~is_ft).sum())
same = is_ft & (board["train_condition"].astype(str).str.lower() == board["condition"].str.lower())
n_adapter = int(same.sum())
n_transfer = int((is_ft & ~same.reindex(board.index, fill_value=False)).sum())
assert (n_rows_spider, n_base, n_adapter, n_transfer) == (36, 12, 12, 12), (
    n_rows_spider,
    n_base,
    n_adapter,
    n_transfer,
)

n_items_spider = board["n_items"].unique()
assert list(n_items_spider) == [2057], n_items_spider
n_spider = int(n_items_spider[0])
assert n_spider == int(man["n_spider"])

models = sorted(set(board["base_model"].str.lower()))
assert len(models) == 6, models
families = sorted({m.split("/")[-1].split("-")[0].replace("3.5", "35") for m in models})
assert len(families) == 3, families
expected_models = {
    "unsloth/gemma-3-4b-it",
    "unsloth/gemma-3-12b-it",
    "unsloth/qwen3.5-4b",
    "unsloth/qwen3.5-9b",
    "unsloth/ministral-3-3b-instruct-2512",
    "unsloth/ministral-3-8b-instruct-2512",
}
assert set(models) == expected_models, models

n_rows_bird = len(birdb)
bird_items = birdb["n_items"].unique()
assert n_rows_bird == 18 and list(bird_items) == [500], (n_rows_bird, bird_items)
n_bird = int(bird_items[0])
assert set(birdb["condition"].str.lower()) == {"bird_en"}

n_rows_front = len(front)
front_models = set(front["model"])
assert n_rows_front == 3 and front_models == {"claude-opus-4-6"}, (n_rows_front, front_models)
front_benches = set(front["bench"])
assert front_benches == {"spider_english", "spider_welsh", "bird"}, front_benches

runs_total = int(man["runs_loaded"])
assert runs_total == n_rows_spider + n_rows_bird + n_rows_front == 57
seed = int(man["bootstrap"]["seed"])
resamples = int(man["bootstrap"]["resamples"])

# ---- box text (no em dashes anywhere, checked below) ----
b_source = (
    "Spider source",
    [
        "Questions with gold SQL and databases",
        f"Test bench of {n_spider:,} items plus a training split",
    ],
)
b_en = (
    "English condition",
    [
        "Test questions kept as released",
        f"Test bench n = {n_spider:,}",
    ],
)
b_cy = (
    "Welsh condition",
    [
        "Test questions hand translated in the",
        "localiser, execution gate on every item",
        f"Test bench n = {n_spider:,}",
    ],
)
b_mt = (
    "Fine-tuning data (training split only)",
    [
        "English: training questions as released",
        "Welsh: training questions machine translated with NLLB",
        "MT touches training data only; the test bench is hand translated",
    ],
)
b_grid = (
    "Six-model grid: three families, two sizes each",
    [
        "Gemma 3 4B and 12B      Qwen 3.5 4B and 9B",
        "Ministral 3 3B and 8B",
    ],
)
b_eval = (
    "Training and evaluation",
    [
        "One LoRA adapter per model per condition",
        "One harness for every run: prompt p1, execution accuracy",
        "Local models 4-bit; frontier reference Claude Opus 4.6 via API",
    ],
)
b_spider = (
    "Spider board",
    [
        f"{n_rows_spider} runs",
        f"{n_base} base, {n_adapter} adapter,",
        f"{n_transfer} transfer",
        f"n = {n_spider:,}, EN and CY",
    ],
)
b_bird = (
    "BIRD board",
    [
        f"{n_rows_bird} runs",
        "English only",
        f"n = {n_bird}",
        "",
    ],
)
b_front = (
    "Frontier board",
    [
        f"{n_rows_front} runs",
        "Claude Opus 4.6",
        "Spider EN, Spider CY,",
        "BIRD",
    ],
)
b_analysis = (
    "Analysis",
    [
        f"{runs_total} runs banked; analyses A1 to A5",
        "Paired tests and bootstrap 95 per cent CIs",
        f"seed {seed}, {resamples:,} resamples",
    ],
)

all_text = []
for title, lines in [
    b_source,
    b_en,
    b_cy,
    b_mt,
    b_grid,
    b_eval,
    b_spider,
    b_bird,
    b_front,
    b_analysis,
]:
    all_text.append(title)
    all_text.extend(lines)
for s in all_text:
    assert "\u2014" not in s and "\u2013" not in s, f"dash ban violated: {s}"

# ---- layout ----
INK = "#1a1a1a"
EDGE = "#333333"
STAGE_FILL = "#efefef"
SUB_FILL = "#ffffff"

PAD = 1.3
TITLE_H = 3.1
LINE_H = 2.6
GAP = 4.2


def box_h(lines):
    n = len([l for l in lines if l != ""]) + lines.count("")
    return PAD + TITLE_H + n * LINE_H + PAD


fig_w, fig_h = 6.3, 9.3
fig, ax = plt.subplots(figsize=(fig_w, fig_h))
ax.set_xlim(0, 100)
ax.axis("off")


def draw_box(x, y_top, w, spec, fill):
    title, lines = spec
    h = box_h(lines)
    ax.add_patch(
        Rectangle((x, y_top - h), w, h, facecolor=fill, edgecolor=EDGE, linewidth=1.0, zorder=2)
    )
    cx = x + w / 2
    ty = y_top - PAD - TITLE_H / 2
    ax.text(cx, ty, title, ha="center", va="center", fontsize=9.5, fontweight="bold", color=INK, zorder=3)
    for i, line in enumerate(lines):
        ly = y_top - PAD - TITLE_H - (i + 0.5) * LINE_H
        if line:
            ax.text(cx, ly, line, ha="center", va="center", fontsize=8.0, color=INK, zorder=3)
    return {"x": x, "w": w, "top": y_top, "bot": y_top - h, "cx": cx}


def arrow(x0, y0, x1, y1):
    ax.add_patch(
        FancyArrowPatch(
            (x0, y0),
            (x1, y1),
            arrowstyle="-|>",
            mutation_scale=11,
            linewidth=1.0,
            color=EDGE,
            shrinkA=0,
            shrinkB=0,
            zorder=1,
        )
    )


y = 114.0
g1 = draw_box(18, y, 64, b_source, STAGE_FILL)

y = g1["bot"] - GAP
b_en_padded = (b_en[0], b_en[1] + [""] * (len(b_cy[1]) - len(b_en[1])))
g_en = draw_box(2, y, 46.5, b_en_padded, SUB_FILL)
g_cy = draw_box(51.5, y, 46.5, b_cy, SUB_FILL)
arrow(g1["cx"] - 8, g1["bot"], g_en["cx"], y)
arrow(g1["cx"] + 8, g1["bot"], g_cy["cx"], y)

y = min(g_en["bot"], g_cy["bot"]) - GAP
g_mt = draw_box(8, y, 84, b_mt, STAGE_FILL)
arrow(g_en["cx"], g_en["bot"], g_mt["cx"] - 12, y)
arrow(g_cy["cx"], g_cy["bot"], g_mt["cx"] + 12, y)

y = g_mt["bot"] - GAP
g_grid = draw_box(13, y, 74, b_grid, STAGE_FILL)
arrow(g_mt["cx"], g_mt["bot"], g_grid["cx"], y)

y = g_grid["bot"] - GAP
g_eval = draw_box(8, y, 84, b_eval, STAGE_FILL)
arrow(g_grid["cx"], g_grid["bot"], g_eval["cx"], y)

y = g_eval["bot"] - GAP
g_sp = draw_box(2.5, y, 30, b_spider, SUB_FILL)
g_bd = draw_box(35, y, 30, b_bird, SUB_FILL)
g_fr = draw_box(67.5, y, 30, b_front, SUB_FILL)
arrow(g_eval["cx"] - 20, g_eval["bot"], g_sp["cx"], y)
arrow(g_eval["cx"], g_eval["bot"], g_bd["cx"], y)
arrow(g_eval["cx"] + 20, g_eval["bot"], g_fr["cx"], y)

y = min(g_sp["bot"], g_bd["bot"], g_fr["bot"]) - GAP
g_an = draw_box(11, y, 78, b_analysis, STAGE_FILL)
arrow(g_sp["cx"], g_sp["bot"], g_an["cx"] - 20, y)
arrow(g_bd["cx"], g_bd["bot"], g_an["cx"], y)
arrow(g_fr["cx"], g_fr["bot"], g_an["cx"] + 20, y)

ax.set_ylim(g_an["bot"] - 2, 116)

fig.savefig(OUT_PNG, dpi=300, bbox_inches="tight", facecolor="white")
fig.savefig(OUT_PDF, bbox_inches="tight", facecolor="white")
plt.close(fig)
print("written:", OUT_PNG)
print("written:", OUT_PDF)
