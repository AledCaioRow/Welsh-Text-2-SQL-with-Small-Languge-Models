# fig_F3_2.py
# Figure F3.2: the p1 evaluation prompt, verbatim, assembled for one real Spider item.
# The instruction text is asserted against the sha256 prefix that every run notebook
# asserts at run time (c7e8631a429b9e8e), so the figure cannot silently drift from p1.
# render_ddl and build_prompt below are verbatim copies of the harness functions in
# FRONTIER_SPIDER.ipynb (cell 3), which are themselves verbatim from the SLM eval
# harness. The schema and question are read from the banked English test bench.
#
# Reads (absolute paths, banked files only):
#   <repo>/code/run notebooks/FRONTIER_SPIDER.ipynb
#   <repo>/benchmark/english/test/test_tables.json
#   <repo>/benchmark/english/test/test.json
# Writes:
#   <repo>/results/figures/fig_F3_2.png (300 dpi)
#   <repo>/results/figures/fig_F3_2.pdf
#
# Deterministic, no network, no interactivity. No em dashes anywhere in panel text.

import hashlib
import json
import textwrap
from pathlib import Path

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.lines import Line2D
import os
REPO = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", ".."))

# ---------------- paths ----------------
NB_PATH = Path(os.path.join(REPO, "code", "run notebooks", "FRONTIER_SPIDER.ipynb"))
TABLES_PATH = Path(os.path.join(REPO, "benchmark", "english", "test", "test_tables.json"))
ITEMS_PATH = Path(os.path.join(REPO, "benchmark", "english", "test", "test.json"))
OUT_DIR = Path(os.path.join(REPO, "results", "figures"))
OUT_PNG = OUT_DIR / "fig_F3_2.png"
OUT_PDF = OUT_DIR / "fig_F3_2.pdf"

# ---------------- the p1 instruction, verbatim, hash-asserted ----------------
INSTRUCTION = ('You are a text-to-SQL system. Given a database schema and a question, '
               'write one valid SQLite query that answers the question. '
               'Output only the SQL query, with no explanation and no markdown.')
SHA16 = hashlib.sha256(INSTRUCTION.encode()).hexdigest()[:16]
assert SHA16 == 'c7e8631a429b9e8e', 'INSTRUCTION drifted from p1!'

# Confirm the same assertion constant sits in the frontier notebook on disk,
# so the figure is tied to the artefact it cites.
nb_text = NB_PATH.read_text(encoding="utf-8")
assert 'c7e8631a429b9e8e' in nb_text, 'sha assertion constant not found in FRONTIER_SPIDER.ipynb'
assert 'You are a text-to-SQL system' in nb_text, 'p1 instruction not found in FRONTIER_SPIDER.ipynb'


# ---------------- harness functions, verbatim from FRONTIER_SPIDER.ipynb cell 3 ----------------
def render_ddl(meta):
    tnames, cols = meta['table_names_original'], meta['column_names_original']
    ctypes, pks, fks = meta.get('column_types', []), meta.get('primary_keys', []), meta.get('foreign_keys', [])
    pk_cols = set()
    for pk in pks: pk_cols.update(pk if isinstance(pk, list) else [pk])
    tab_cols = {i: [] for i in range(len(tnames))}
    for ci, (ti, cn) in enumerate(cols):
        if ti >= 0: tab_cols[ti].append((ci, cn, ctypes[ci] if ci < len(ctypes) else 'text'))
    fk_by_tab = {}
    for src, ref in fks:
        fk_by_tab.setdefault(cols[src][0], []).append(
            f'FOREIGN KEY ("{cols[src][1]}") REFERENCES "{tnames[cols[ref][0]]}" ("{cols[ref][1]}")')
    stmts = []
    for ti, tn in enumerate(tnames):
        lines = [f'"{c}" {t.upper()}' + (' PRIMARY KEY' if ci in pk_cols else '')
                 for ci, c, t in tab_cols[ti]] + fk_by_tab.get(ti, [])
        stmts.append(f'CREATE TABLE "{tn}" (\n  ' + ',\n  '.join(lines) + '\n);')
    return '\n\n'.join(stmts)


def build_prompt(ddl_map, db_id, question):
    return (f'{INSTRUCTION}\n\n'
            f'### Database schema:\n{ddl_map[db_id]}\n\n'
            f'### Question:\n{question}\n\n'
            f'### SQL:')


# ---------------- assemble the real prompt for one item ----------------
tables = json.load(open(TABLES_PATH, encoding="utf-8"))
items = json.load(open(ITEMS_PATH, encoding="utf-8"))
meta = {t['db_id']: t for t in tables}

DB_ID = 'pilot_1'  # smallest schema on the bench: two tables, six columns, one foreign key
item = next(it for it in items if it['db_id'] == DB_ID)  # first pilot_1 item, deterministic
assert item['question'] == 'What is the name of the oldest pilot?', 'bench item drifted'

ddl_map = {DB_ID: render_ddl(meta[DB_ID])}
prompt = build_prompt(ddl_map, DB_ID, item['question'])

# ---------------- typeset ----------------
# The instruction is a single line inside the prompt string; it is wrapped here
# for display only. Everything after it keeps the harness's own line breaks.
wrapped_instruction = textwrap.wrap(INSTRUCTION, width=70)
rest = prompt[len(INSTRUCTION):]  # begins with '\n\n### Database schema:...'
prompt_lines = wrapped_instruction + rest.split('\n')

# Section spans (line indices into prompt_lines) for the margin labels.
n_ins = len(wrapped_instruction)


def find_line(s):
    return prompt_lines.index(s)


sec_schema_start = find_line('### Database schema:')
sec_question_start = find_line('### Question:')
sec_sql_start = find_line('### SQL:')
sections = [
    ('instruction (p1, fixed,\nsha256 prefix\nc7e8631a429b9e8e)', 0, n_ins - 1),
    ('database schema\n(render_ddl output,\nfull schema for pilot_1)', sec_schema_start, sec_question_start - 2),
    ('question\n(verbatim bench item)', sec_question_start, sec_question_start + 1),
    ('generation cue', sec_sql_start, sec_sql_start),
]

n_lines = len(prompt_lines)

# Geometry: one unit per text line, top down.
LINE_H = 1.0
mono = {'family': 'DejaVu Sans Mono'}
sans = {'family': 'DejaVu Sans'}
INK = '#1a1a1a'
MUT = '#555555'
RULE = '#999999'
BOX_BG = '#f7f7f7'

fig_w, fig_h = 6.9, 6.4
fig, ax = plt.subplots(figsize=(fig_w, fig_h))
ax.set_xlim(0, 100)
ax.set_ylim(0, n_lines + 2)
ax.invert_yaxis()
ax.axis('off')

# Prompt box.
box_x0, box_x1 = 1.5, 72.5
ax.add_patch(plt.Rectangle((box_x0, -0.4), box_x1 - box_x0, n_lines + 0.9,
                           facecolor=BOX_BG, edgecolor='#333333', linewidth=0.9, zorder=1))

# Prompt text, line by line.
for i, line in enumerate(prompt_lines):
    ax.text(box_x0 + 1.6, i * LINE_H + 0.35, line, fontsize=8.2, color=INK,
            va='center', ha='left', zorder=3, **mono)

# Margin labels with a thin bracket rule per section.
bx = box_x1 + 2.2
for label, a, b in sections:
    y0, y1 = a * LINE_H - 0.15, b * LINE_H + 0.85
    ax.add_line(Line2D([bx, bx], [y0, y1], color=RULE, linewidth=1.1, zorder=2))
    ax.add_line(Line2D([bx, bx + 1.2], [y0, y0], color=RULE, linewidth=1.1, zorder=2))
    ax.add_line(Line2D([bx, bx + 1.2], [y1, y1], color=RULE, linewidth=1.1, zorder=2))
    ax.text(bx + 2.6, (y0 + y1) / 2, label, fontsize=7.3, color=MUT,
            va='center', ha='left', linespacing=1.35, **sans)

fig.text(0.03, 0.982, 'The p1 evaluation prompt, verbatim, assembled for one Spider item',
         ha='left', va='top', fontsize=10.5, color=INK, **sans)
fig.text(0.03, 0.948,
         'Database pilot_1, English test bench. The same prompt builder serves every model, '
         'local and frontier.', fontsize=8, color=MUT, ha='left', va='top', **sans)

footer = ('Instruction verbatim from the run harness, sha256 prefix asserted at run time in every '
          'eval notebook.\n'
          'Schema rendered by render_ddl from test_tables.json; question from test.json '
          '(English test bench).\n'
          'The instruction is a single line in the prompt string; it is wrapped here for display only.')
fig.text(0.03, 0.012, footer, fontsize=6.8, color=MUT, ha='left', va='bottom',
         linespacing=1.45, **sans)

fig.subplots_adjust(left=0.02, right=0.99, top=0.905, bottom=0.075)

# ---------------- no-em-dash gate over every string drawn on the panel ----------------
panel_text = '\n'.join(prompt_lines) + ''.join(l for l, _, _ in sections) + footer
for bad in ('\u2014', '\u2013'):
    assert bad not in panel_text, 'em or en dash found in panel text'

OUT_DIR.mkdir(parents=True, exist_ok=True)
fig.savefig(OUT_PNG, dpi=300)
fig.savefig(OUT_PDF)
plt.close(fig)
print('written:', OUT_PNG)
print('written:', OUT_PDF)
