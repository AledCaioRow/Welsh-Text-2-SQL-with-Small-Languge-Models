# fig_F2_1.py
# Figure F2.1: the Mother case from the Welsh localiser.
# One English value, four Welsh surface forms: stored cell, LIKE pattern,
# quoted string in a question, soft-mutated running text.
# Reads ONLY banked bundle files by absolute path. Deterministic, no network.
# Writes fig_F2_1.png (300 dpi) and fig_F2_1.pdf next to this script.
# No em dashes anywhere in panel text.

import json
import re
import sqlite3
import sys
from pathlib import Path

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.lines import Line2D
import os
REPO = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", ".."))

ROOT = Path(os.path.join(REPO, "benchmark"))
EN_JSON = ROOT / "english" / "test" / "test.json"
CY_JSON = ROOT / "welsh" / "test" / "test.json"
EN_GOLD = ROOT / "english" / "test" / "test_gold.sql"
CY_GOLD = ROOT / "welsh" / "test" / "test_gold.sql"
EN_DB = ROOT / "english" / "test" / "test_database" / "real_estate_rentals" / "real_estate_rentals.sqlite"
CY_DB = ROOT / "welsh" / "test" / "test_database" / "rhentu_eiddo" / "rhentu_eiddo.sqlite"

OUT_DIR = Path(os.path.join(REPO, "results", "figures"))
OUT_PNG = OUT_DIR / "fig_F2_1.png"
OUT_PDF = OUT_DIR / "fig_F2_1.pdf"

# Item indices in the current v2 bundles (0-based, 2,057 items).
IDX_QUOTED = 1320   # question quoting the string, gold uses LIKE
IDX_MUTATED = 1362  # question with the soft-mutated running-text form

PLACEHOLDER = "[ALED: confirm strings]"
flags = []


def read_json(path):
    with open(path, encoding="utf-8") as f:
        return json.load(f)


def gold_line(path, idx):
    with open(path, encoding="utf-8") as f:
        lines = f.read().splitlines()
    return lines[idx]


def like_pattern(sql_line):
    m = re.search(r'LIKE\s+"([^"]+)"', sql_line)
    return m.group(1) if m else None


def cell_value(db_path, table, column, like):
    con = sqlite3.connect(db_path)
    try:
        rows = con.execute(
            f'SELECT DISTINCT "{column}" FROM "{table}" WHERE "{column}" LIKE ?', (like,)
        ).fetchall()
    finally:
        con.close()
    return rows[0][0] if rows else None


def fragment(text, token, before=12, after=12, max_len=32):
    # Short context slice around the first occurrence of token.
    pos = text.find(token)
    if pos < 0:
        return None
    lo = max(0, pos - before)
    hi = min(len(text), pos + len(token) + after)
    # snap to word boundaries
    while lo > 0 and text[lo - 1] != " ":
        lo -= 1
    while hi < len(text) and text[hi] != " ":
        hi += 1
    frag = text[lo:hi].strip().rstrip(",.?")
    clipped_end = hi < len(text)
    # hard cap: drop whole words, keep the token inside
    words = frag.split(" ")
    while len(" ".join(words)) > max_len and len(words) > 1:
        if token in " ".join(words[:-1]):
            words = words[:-1]
            clipped_end = True
        elif token in " ".join(words[1:]):
            words = words[1:]
            lo = 1  # mark front clipped
        else:
            break
    frag = " ".join(words).rstrip(",.?")
    pre = "..." if lo > 0 else ""
    post = "..." if clipped_end else ""
    return pre + frag + post


def need(value, what):
    if value is None:
        flags.append(what)
        return PLACEHOLDER
    return value


# ---- pull the real strings from the banked bundles -------------------------

en_items = read_json(EN_JSON)
cy_items = read_json(CY_JSON)

en_q_quoted = en_items[IDX_QUOTED]["question"]
cy_q_quoted = cy_items[IDX_QUOTED]["question"]
en_q_mut = en_items[IDX_MUTATED]["question"]
cy_q_mut = cy_items[IDX_MUTATED]["question"]

en_like = need(like_pattern(gold_line(EN_GOLD, IDX_QUOTED)), "EN LIKE pattern")
cy_like = need(like_pattern(gold_line(CY_GOLD, IDX_QUOTED)), "CY LIKE pattern")

en_cell = need(
    cell_value(EN_DB, "Ref_User_Categories", "User_category_description", "%Mother"),
    "EN stored cell",
)
cy_cell = need(
    cell_value(CY_DB, "categoriau_defnyddiwr_cyf", "disgrifiad_categori_defnyddiwr", "Mam%"),
    "CY stored cell",
)

frag_en_quoted = need(fragment(en_q_quoted, "'Mother'", before=10, after=8),
                      "EN quoted fragment")
frag_cy_quoted = need(fragment(cy_q_quoted, "'Mam'", before=10, after=8),
                      "CY quoted fragment")
frag_en_mut = need(fragment(en_q_mut, "mothers", before=10, after=12),
                   "EN running-text fragment")
frag_cy_mut = need(fragment(cy_q_mut, "famau", before=8, after=12),
                   "CY running-text fragment")

# sanity: the expected strings, warn but do not die if the bundle drifted
expected = {
    "EN cell": (en_cell, "Single Mother"),
    "CY cell": (cy_cell, "Mam Sengl"),
    "EN LIKE": (en_like, "%Mother"),
    "CY LIKE": (cy_like, "Mam%"),
}
for name, (got, want) in expected.items():
    if got != want:
        flags.append(f"{name}: expected {want!r}, bundle gives {got!r}")

# ---- panel content ---------------------------------------------------------

rows = [
    {
        "label": "Database cell",
        "sub": "stored value, never mutates",
        "en_tok": en_cell,
        "en_ctx": "table Ref_User_Categories",
        "cy_tok": cy_cell,
        "cy_ctx": "table categoriau_defnyddiwr_cyf",
    },
    {
        "label": "LIKE pattern, gold SQL",
        "sub": "wildcard changes side",
        "en_tok": f'LIKE "{en_like}"',
        "en_ctx": "Mother at the end of the value",
        "cy_tok": f'LIKE "{cy_like}"',
        "cy_ctx": "Mam at the start: head noun first",
    },
    {
        "label": "Question, quoted string",
        "sub": "citation form kept",
        "en_tok": "'Mother'",
        "en_ctx": frag_en_quoted,
        "cy_tok": "'Mam'",
        "cy_ctx": frag_cy_quoted,
    },
    {
        "label": "Question, running text",
        "sub": "soft mutation after i, m to f",
        "en_tok": "mothers",
        "en_ctx": frag_en_mut,
        "cy_tok": "famau",
        "cy_ctx": frag_cy_mut,
    },
]

TITLE = "The Mother case: one translation decision, four surface forms"
SUBTITLE = ("Spider database real_estate_rentals, Welsh bundle rhentu_eiddo. "
            "The English value is Single Mother.")
FOOTER = ("A single find and replace cannot cover these. The stored value keeps its citation form,\n"
          "the wildcard changes side because Welsh puts the head noun first, and running Welsh text\n"
          "mutates m to f after i. Each occurrence carried its own human decision in the localiser.")
SOURCE = ("Source: v2\\benchmarks\\english\\test and v2\\benchmarks\\welsh\\test "
          "(test.json, test_gold.sql, test_database), item indices 1320 and 1362 of 2,057.")

if flags:
    SUBTITLE = SUBTITLE + "  " + PLACEHOLDER

# guard: no em or en dashes in any panel text
all_text = [TITLE, SUBTITLE, FOOTER, SOURCE]
for r in rows:
    all_text.extend([r["label"], r["sub"], r["en_tok"], r["en_ctx"], r["cy_tok"], r["cy_ctx"]])
for t in all_text:
    if "\u2014" in t or "\u2013" in t:
        sys.exit(f"dash rule violated in panel text: {t!r}")

# ---- draw ------------------------------------------------------------------

INK = "#1c1c22"
SECOND = "#44444c"
MUTED = "#73737c"
ACCENT = "#1f4e8c"        # Welsh token ink, dark blue, reads mid-dark in greyscale
CHIP_EN_FC = "#f1f1f4"
CHIP_EN_EC = "#c6c6cd"
CHIP_CY_FC = "#e7edf6"
CHIP_CY_EC = "#a3b8d6"
RULE = "#d2d2d8"

plt.rcParams.update({
    "font.family": "DejaVu Sans",
    "pdf.fonttype": 42,
    "svg.fonttype": "none",
})
MONO = "DejaVu Sans Mono"

fig = plt.figure(figsize=(7.2, 4.9), dpi=300)
ax = fig.add_axes([0, 0, 1, 1])
ax.set_xlim(0, 100)
ax.set_ylim(0, 100)
ax.axis("off")
fig.patch.set_facecolor("white")

X_LABEL = 3.5
X_EN = 36.0
X_CY = 69.5
X_ARROW = 66.2

ax.text(X_LABEL, 95.5, TITLE, fontsize=12, fontweight="bold", color=INK, va="top")
ax.text(X_LABEL, 90.6, SUBTITLE, fontsize=8, color=MUTED, va="top")

# column headers
HDR_Y = 84.8
ax.text(X_LABEL, HDR_Y, "WHERE IT OCCURS", fontsize=7.2, color=MUTED, va="center")
ax.text(X_EN, HDR_Y, "ENGLISH", fontsize=7.2, color=MUTED, va="center")
ax.text(X_CY, HDR_Y, "WELSH", fontsize=7.2, color=MUTED, va="center")
ax.add_line(Line2D([X_LABEL, 96.5], [82.8, 82.8], color=RULE, lw=0.8))

row_tops = [80.5, 66.5, 52.5, 38.5]
ROW_H = 14.0

for r, top in zip(rows, row_tops):
    y_tok = top - 3.6
    y_ctx = top - 9.4
    ax.text(X_LABEL, y_tok, r["label"], fontsize=9, fontweight="bold",
            color=SECOND, va="center")
    ax.text(X_LABEL, y_ctx, r["sub"], fontsize=7.4, color=MUTED, va="center")

    ax.text(X_EN, y_tok, r["en_tok"], fontsize=9.5, fontweight="bold",
            family=MONO, color=INK, va="center",
            bbox=dict(boxstyle="round,pad=0.38", fc=CHIP_EN_FC, ec=CHIP_EN_EC, lw=0.8))
    ax.text(X_EN, y_ctx, r["en_ctx"], fontsize=7.2, color=MUTED, va="center")

    ax.text(X_ARROW, y_tok, "\u2192", fontsize=9, color=MUTED,
            va="center", ha="center")

    ax.text(X_CY, y_tok, r["cy_tok"], fontsize=9.5, fontweight="bold",
            family=MONO, color=ACCENT, va="center",
            bbox=dict(boxstyle="round,pad=0.38", fc=CHIP_CY_FC, ec=CHIP_CY_EC, lw=0.8))
    ax.text(X_CY, y_ctx, r["cy_ctx"], fontsize=7.2, color=MUTED, va="center")

    y_rule = top - ROW_H + 1.2
    ax.add_line(Line2D([X_LABEL, 96.5], [y_rule, y_rule], color=RULE, lw=0.6))

ax.text(X_LABEL, 22.0, FOOTER, fontsize=7.8, color=SECOND, va="top", linespacing=1.45)
ax.text(X_LABEL, 6.6, SOURCE, fontsize=6.6, color=MUTED, va="top")

fig.savefig(OUT_PNG, dpi=300, facecolor="white")
fig.savefig(OUT_PDF, facecolor="white")
plt.close(fig)

print("written:", OUT_PNG)
print("written:", OUT_PDF)
if flags:
    print("FLAGS for Aled:")
    for f in flags:
        print(" -", f)
else:
    print("all strings pulled from the banked bundles, no placeholders")
