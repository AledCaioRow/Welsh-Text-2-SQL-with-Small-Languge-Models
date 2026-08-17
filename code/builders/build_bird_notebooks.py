"""Build the BIRD Mini-Dev transfer notebooks (builder version bird-v1).

Built to "v2/SPEC bird run.md". Sources:
  v2/notebooks run-v11/RUN_ministral3.ipynb   the proven of-record skeleton (every cell)
  v2/notebooks run-v11/RUN_qwen35.ipynb       MODELS entries for the qwen35 family
  v2/notebooks run-v11/RUN_gemma3.ipynb       MODELS entries for the gemma3 family
  v2/results/results_summary_all.csv          repo ids + adapter paths, asserted never guessed
  v2/benchmarks/bird_minidev_en/              the bundle (step 0, build_bird_bundle.py)
Emits:
  v2/notebooks bird-v1/BIRD_PREFLIGHT.ipynb   the gate: bundle, gold, prompt-length, smoke
  v2/notebooks bird-v1/BIRD_RUN.ipynb         the overnight runner (core six, eval-only)
  v2/notebooks bird-v1/BUILD_NOTE.txt

Method, same as build_transfer_notebooks.py: every skeleton cell is carried over verbatim
(outputs stripped) except surgical patches, each anchored on an exact string that must
appear exactly once or the build aborts. The eval science cells (primitives, bundles,
load/generate, scoring, CSV) are therefore the SAME extracted eval-v3.2 code every other
runner carries, plus the three spec'd bird guards:
  - difficulty passthrough: BIRD's own labels, per item; Spider hardness parser bypassed
  - gold exclusion: gold error/timeout -> excluded_gold_error, dropped from the denominator
  - CSV isolation: results/bird/ + results_summary_bird.csv; the Spider CSVs are NEVER
    written by these notebooks (with bird-only CONDS the frozen rebuild would have
    clobbered results_summary_all.csv - that is the one frozen call this builder removes)

Deterministic: same sources give byte-identical notebooks; rerun any time to verify
(the builder prints unchanged/rewritten per file).

Style rules honoured in all generated text: plain, terse, no em dashes.
"""
import ast
import csv
import hashlib
import json
import pprint
from pathlib import Path

BUILDER_VERSION = 'bird-v1'
BUILD_DATE = '2026-08-05'
V2 = Path(__file__).resolve().parent
SRC_DIR = V2 / 'notebooks run-v11'
OUT_DIR = V2 / 'notebooks bird-v1'
SKELETON = SRC_DIR / 'RUN_ministral3.ipynb'
CSV_ALL = V2 / 'results' / 'results_summary_all.csv'
BUNDLE = V2 / 'benchmarks' / 'bird_minidev_en'

EXPECTED_CELLS = 19
CELL_TITLE, CELL_CONFIG, CELL_GUARDS, CELL_MOUNT = 0, 1, 2, 5
CELL_NAMING, CELL_SCORE, CELL_CSV, CELL_TRAIN, CELL_DRIVER, CELL_NOTES = 9, 10, 11, 15, 17, 18

CORE_ORDER = ['ministral3_8b', 'qwen35_9b']
EXTENSION_ORDER = ['gemma3_12b', 'gemma3_4b', 'qwen35_4b', 'ministral3_3b']
MODELS_NB_KEYS = ('model_id', 'fallback_id', 'display', 'template', 'alt_template',
                  'quant4', 'params_b', 'batch_start', 'gpu', 'train_amp')
DRIVE_V2 = '/content/drive/MyDrive/Syn-SQL Spider train  BIRD train/v2'


def cell_src(cell):
    return ''.join(cell['source'])


def set_src(cell, text):
    cell['source'] = text.splitlines(keepends=True)


def code_cell(text):
    return {'cell_type': 'code', 'metadata': {}, 'execution_count': None, 'outputs': [],
            'source': text.splitlines(keepends=True)}


def md_cell(text):
    return {'cell_type': 'markdown', 'metadata': {}, 'source': text.splitlines(keepends=True)}


def replace_once(text, old, new, what):
    n = text.count(old)
    assert n == 1, f'anchor for {what} found {n} times (expected 1). Source drifted, aborting.'
    return text.replace(old, new)


def load_nb(path):
    return json.loads(path.read_text(encoding='utf-8'))


def parse_models(nb, fam):
    cfg = cell_src(nb['cells'][CELL_CONFIG])
    i = cfg.find('MODELS = {')
    assert i >= 0, f'{fam}: MODELS literal not found in config cell'
    d = ast.literal_eval(cfg[i + len('MODELS = '):])
    assert isinstance(d, dict) and d, f'{fam}: MODELS did not parse to a dict'
    for k, v in d.items():
        assert tuple(v.keys()) == MODELS_NB_KEYS, f'{fam}: MODELS[{k}] keys drifted: {tuple(v.keys())}'
    return d


# ----------------------------------------------------------------------------------------------
# Load sources, merge the six-model grid, cross-check against the results CSV (never guessed)
# ----------------------------------------------------------------------------------------------

NB_MIN = load_nb(SKELETON)
NB_QWEN = load_nb(SRC_DIR / 'RUN_qwen35.ipynb')
NB_GEM = load_nb(SRC_DIR / 'RUN_gemma3.ipynb')
for nb, fam in ((NB_MIN, 'ministral3'), (NB_QWEN, 'qwen35'), (NB_GEM, 'gemma3')):
    assert len(nb['cells']) == EXPECTED_CELLS, f'{fam}: {len(nb["cells"])} cells, expected {EXPECTED_CELLS}'

MODELS_ALL = {}
MODELS_ALL.update(parse_models(NB_MIN, 'ministral3'))
MODELS_ALL.update(parse_models(NB_QWEN, 'qwen35'))
MODELS_ALL.update(parse_models(NB_GEM, 'gemma3'))
GRID = CORE_ORDER + EXTENSION_ORDER
assert set(GRID) <= set(MODELS_ALL), f'grid keys missing from parsed MODELS: {set(GRID) - set(MODELS_ALL)}'
MODELS_SIX = {k: MODELS_ALL[k] for k in GRID}

assert CSV_ALL.exists(), f'missing {CSV_ALL} - the CSV is the authority for repo ids and adapter paths'
with open(CSV_ALL, encoding='utf-8', newline='') as _f:
    _rows = list(csv.DictReader(_f))
_recorded_ids = {r['model_id'] for r in _rows}
for k in GRID:
    mid = MODELS_SIX[k]['model_id']
    assert mid in _recorded_ids, f'{k}: base repo id {mid!r} not recorded in results_summary_all.csv'
    for tc in ('english', 'welsh'):
        ap = f"{DRIVE_V2}/fine tune models/{MODELS_SIX[k]['display']}_{tc}_full_lf/adapter"
        assert ap in _recorded_ids, f'{k}: adapter path {ap!r} not recorded in results_summary_all.csv'
print(f'CSV cross-check OK: {len(GRID)} base repo ids and {len(GRID) * 2} adapter paths all '
      'recorded in results_summary_all.csv')

for p in (BUNDLE / 'test' / 'test.json', BUNDLE / 'test' / 'test_tables.json',
          BUNDLE / 'test' / 'test_database', BUNDLE / 'BUNDLE_NOTE.txt'):
    assert p.exists(), f'bundle incomplete: {p} missing - run build_bird_bundle.py first'
assert len(json.loads((BUNDLE / 'test' / 'test.json').read_text(encoding='utf-8'))) == 500

# ----------------------------------------------------------------------------------------------
# Shared patch texts
# ----------------------------------------------------------------------------------------------

OLD_CONDS_BLOCK = """\
# english and welsh only in this phase (spec 2026-07-31). wenglish and engwelsh are enabled
# later with one-line edits here, for example:
#   BASE_EVAL_CONDS += ['wenglish', 'engwelsh']
#   ADAPTER_EVAL_CONDS['welsh'] += ['wenglish', 'engwelsh']
BASE_EVAL_CONDS = ['welsh', 'english']          # steps 1+2 of each block, one load for both
TRAIN_CONDS = ['welsh', 'english']              # steps 3 and 5
ADAPTER_EVAL_CONDS = {'welsh': ['welsh'], 'english': ['english']}   # steps 4 and 6, no cross evals"""

NEW_CONDS_BLOCK = """\
# BIRD Mini-Dev transfer run (SPEC bird run.md): eval-only, one benchmark, no training.
# Per model: base on bird500, then the english adapter, then the welsh adapter.
BASE_EVAL_CONDS = ['bird']                      # step 1 of each block
TRAIN_CONDS = ['english', 'welsh']              # adapter EVAL order only - trains never run here
ADAPTER_EVAL_CONDS = {'english': ['bird'], 'welsh': ['bird']}   # both Spider adapters on bird500
EVAL_ONLY = True   # bird runner: evals only. The grid train steps below skip on their banked
                   # training summaries anyway; this flag is the mechanical backstop so an
                   # unattended session can never start a train."""

OLD_ORDER_BLOCK = """\
# This family's block, screen order (large first) so an early death banks the best model:
MODEL_ORDER = ['ministral3_8b', 'ministral3_3b']"""

NEW_ORDER_BLOCK = """\
# Core scope, winner-first (spec: CU dies gracefully): an early death still banks the
# headline min8b trio. The extension tier is OFF by default; enable it ONLY when the core
# six are banked and CU remains, by filling in the list (gemma12b trio first, then the
# 4b-class trios):
MODEL_ORDER = ['ministral3_8b', 'qwen35_9b']
EXTENSION_MODEL_ORDER = []   # default OFF. Full tier, in order:
                             # ['gemma3_12b', 'gemma3_4b', 'qwen35_4b', 'ministral3_3b']
MODEL_ORDER = MODEL_ORDER + EXTENSION_MODEL_ORDER"""

NEW_MAXSEQ_BLOCK = """\
MAX_SEQ_LENGTH = 8192     # eval-only context bump: BIRD schemas are far fatter than Spider's
                          # (the frozen 4096 was tuned to Spider). The preflight renders all
                          # 500 prompts against this and stamps the value; generate_run
                          # hard-asserts the fit at run time. This runner never trains."""

NEW_HARDNESS_BLOCK = """\


# BIRD's own difficulty labels, carried per item by the bundle. The Spider hardness parser
# (easy/medium/hard/extra) is bypassed entirely for bird runs - it chokes on BIRD gold SQL.
HARDNESS_KEYS = ('simple', 'moderate', 'challenging')
"""


def patch_config(banner_nb):
    cfg = cell_src(NB_MIN['cells'][CELL_CONFIG])
    cfg = replace_once(cfg, 'CONFIG (RUN_ministral3.ipynb, run-v11)',
                       f'CONFIG ({banner_nb}, {BUILDER_VERSION})', 'config banner')
    cfg = replace_once(cfg, OLD_ORDER_BLOCK, NEW_ORDER_BLOCK, 'MODEL_ORDER block')
    cfg = replace_once(cfg, OLD_CONDS_BLOCK, NEW_CONDS_BLOCK, 'conds block')
    cfg = replace_once(cfg, 'run_report_<family>.txt', 'run_report_bird.txt', 'quit comment')
    cfg = replace_once(cfg, "NOTEBOOK_VERSION = 'eval-v3.2+run-v11'",
                       f"NOTEBOOK_VERSION = 'eval-v3.2+{BUILDER_VERSION}'", 'notebook version')
    cfg = replace_once(cfg, "CONDS = ('english', 'welsh', 'wenglish', 'engwelsh')",
                       "CONDS = ('bird', 'english', 'welsh')   # bird = the only eval condition here;\n"
                       "                                       # english/welsh stay listed so adapter\n"
                       "                                       # train_conditions resolve by name",
                       'CONDS tuple')
    cfg = replace_once(cfg, 'N_ITEMS = 2057', 'N_ITEMS = 500                       # BIRD Mini-Dev',
                       'N_ITEMS')
    cfg = replace_once(cfg, 'MAX_SEQ_LENGTH = 4096', NEW_MAXSEQ_BLOCK, 'context bump')
    assert 'QUERY_TIMEOUT_S = 30' in cfg, 'QUERY_TIMEOUT_S drifted from the spec value of 30'
    i = cfg.find('MODELS = {')
    assert i >= 0, 'MODELS literal not found for replacement'
    models_txt = 'MODELS = ' + pprint.pformat(
        {k: {kk: MODELS_SIX[k][kk] for kk in MODELS_NB_KEYS} for k in GRID},
        width=96, sort_dicts=False)
    cfg = cfg[:i] + models_txt + NEW_HARDNESS_BLOCK
    return cfg


def patch_guards(lock_suffix, nb_file, with_gate):
    grd = cell_src(NB_MIN['cells'][CELL_GUARDS])
    grd = replace_once(grd, '.session_lock_ministral3', f'.session_lock_{lock_suffix}',
                       'session lock name')
    grd = replace_once(grd, 'another session started RUN_ministral3.ipynb',
                       f'another session started {nb_file}', 'lock warning text')
    if with_gate:
        grd = replace_once(
            grd,
            "assert os.path.isdir(_v2dir), 'v2 folder not found: ' + _v2dir",
            "assert os.path.isdir(_v2dir), 'v2 folder not found: ' + _v2dir\n"
            "\n"
            "# THE GATE (SPEC bird run.md): no preflight, no spend. BIRD_PREFLIGHT.ipynb writes\n"
            "# this file only when every check passed; without it this runner refuses to start.\n"
            "_gate = _v2dir + '/results/bird/PREFLIGHT_ALL_CLEAN.txt'\n"
            "assert os.path.isfile(_gate), (\n"
            "    'PREFLIGHT gate file missing: ' + _gate + '\\n'\n"
            "    'Run BIRD_PREFLIGHT.ipynb (Run all, about 15-20 min) and read its verdict first. '\n"
            "    'If it ended ALL CLEAN the file exists and this cell passes on rerun.')\n"
            "print('preflight gate OK:', _gate)",
            'preflight gate assert')
    return grd


def patch_mount():
    mnt = cell_src(NB_MIN['cells'][CELL_MOUNT])
    mnt = replace_once(
        mnt,
        "    td = ROOT / 'v2' / 'benchmarks' / cond / 'test'",
        "    # bird guard: the bird condition reads the Mini-Dev bundle (build_bird_bundle.py)\n"
        "    _bdir = 'bird_minidev_en' if cond == 'bird' else cond\n"
        "    td = ROOT / 'v2' / 'benchmarks' / _bdir / 'test'",
        'bundle dir map')
    mnt = replace_once(
        mnt,
        "    ctx = dict(cond=cond, test_data=test_data, DDL=ddl,\n"
        "               HARDNESS=[eval_hardness(ex['sql']) for ex in test_data],",
        "    # bird guard: BIRD items carry their own difficulty labels and no Spider parse\n"
        "    # tree; the Spider hardness parser is bypassed for bird (it chokes on BIRD gold)\n"
        "    _hard = ([ex['difficulty'] for ex in test_data] if cond == 'bird'\n"
        "             else [eval_hardness(ex['sql']) for ex in test_data])\n"
        "    ctx = dict(cond=cond, test_data=test_data, DDL=ddl,\n"
        "               HARDNESS=_hard,",
        'hardness bypass')
    mnt = replace_once(
        mnt,
        "        print(f'[{cond}] copying test_database to local disk (~26 MB)...')",
        "        _sz = sum(_f.stat().st_size for _f in Path(dbd).rglob('*') if _f.is_file())\n"
        "        print(f'[{cond}] copying test_database to local disk ({_sz / 2**30:.2f} GB - '\n"
        "              'the bird copy takes a few minutes)...')",
        'copy size print')
    return mnt


def patch_naming():
    nam = cell_src(NB_MIN['cells'][CELL_NAMING])
    nam = replace_once(
        nam,
        "def run_name_for(info, eval_cond):\n"
        "    # adapters have exactly ONE valid stack, so their names never carry a precision suffix\n"
        "    _suf = '_4bit' if (PRECISION == '4bit' and not info['adapter_dir']) else ''\n"
        "    return _clean(f'{info[\"short\"]}_{eval_cond}{_suf}')",
        "def run_name_for(info, eval_cond):\n"
        "    # adapters have exactly ONE valid stack, so their names never carry a precision suffix\n"
        "    # bird guard: result names carry the 500-item marker (spec: ..._bird500); the\n"
        "    # condition column in summaries/CSV says bird_en; the folder is results/bird\n"
        "    _name_cond = 'bird500' if eval_cond == 'bird' else eval_cond\n"
        "    _suf = '_4bit' if (PRECISION == '4bit' and not info['adapter_dir']) else ''\n"
        "    return _clean(f'{info[\"short\"]}_{_name_cond}{_suf}')",
        'bird500 run names')
    return nam


def patch_scoring():
    sc = cell_src(NB_MIN['cells'][CELL_SCORE])
    sc = replace_once(
        sc,
        "rerun to complete first.')\n",
        "rerun to complete first.')\n"
        "    # bird guard (bird-v1): gold exclusion. Every gold query is executed once per\n"
        "    # session with the SAME 30s timeout run_query applies to predictions. An item\n"
        "    # whose GOLD errors or times out is excluded_gold_error: flagged, dropped from\n"
        "    # the denominator, stamped in the summary. Spider never needed this; BIRD DBs\n"
        "    # are big and messy. Spider conditions take the empty-set path (guard, not fork).\n"
        "    _excl_pre, _excl_late = set(), []\n"
        "    if ctx['cond'] == 'bird':\n"
        "        if 'GOLD_ERR' not in ctx:\n"
        "            print('  gold pre-pass: executing all gold queries once (30s timeout each)...')\n"
        "            _ge, _gt0 = {}, time.time()\n"
        "            for _gi, _gex in enumerate(test_data):\n"
        "                _gdb = ctx['LOCAL_DB'] / _gex['db_id'] / (_gex['db_id'] + '.sqlite')\n"
        "                _, _gerr0 = run_query(_gdb, _gex['query'])\n"
        "                if _gerr0 is not None:\n"
        "                    _ge[_gi] = str(_gerr0)\n"
        "                if (_gi + 1) % 100 == 0:\n"
        "                    print(f'    gold {_gi + 1}/{len(test_data)} ({time.time() - _gt0:.0f}s)')\n"
        "            ctx['GOLD_ERR'] = _ge\n"
        "            print(f'  gold pre-pass done: {len(_ge)} excluded_gold_error item(s)')\n"
        "        _excl_pre = set(ctx['GOLD_ERR'])\n",
        'gold pre-pass')
    sc = replace_once(
        sc,
        "        rec = done[i]\n"
        "        pred, err = rec['pred'], None\n"
        "        if pred:\n",
        "        rec = done[i]\n"
        "        pred, err = rec['pred'], None\n"
        "        if i in _excl_pre:\n"
        "            err = 'excluded_gold_error: ' + ctx['GOLD_ERR'][i][:200]\n"
        "        elif pred:\n",
        'per-item exclusion branch')
    sc = replace_once(
        sc,
        "                else:\n"
        "                    err = f'GOLD FAILED (should never happen): {_gerr}'\n",
        "                elif ctx['cond'] == 'bird':\n"
        "                    # borderline gold timeout at compare time: excluded, never\n"
        "                    # blamed on the prediction\n"
        "                    _excl_late.append(i)\n"
        "                    err = f'excluded_gold_error (at compare time): {_gerr}'\n"
        "                else:\n"
        "                    err = f'GOLD FAILED (should never happen): {_gerr}'\n",
        'compare-time gold branch')
    sc = replace_once(
        sc,
        "                      'raw': rec['raw'], 'valid': valid[i], 'correct': correct[i], 'error': err})\n",
        "                      'raw': rec['raw'], 'valid': valid[i], 'correct': correct[i], 'error': err,\n"
        "                      'excluded': (i in _excl_pre or i in _excl_late)})\n",
        'items excluded flag')
    sc = replace_once(
        sc,
        "    n = len(test_data)\n"
        "    acc, vrate = sum(correct) / n, sum(valid) / n\n"
        "    _hn = {h: [it for it in items if it['hardness'] == h] for h in ('easy', 'medium', 'hard', 'extra')}\n",
        "    _excluded = sorted(_excl_pre | set(_excl_late))\n"
        "    for _xi in _excluded:\n"
        "        correct[_xi] = valid[_xi] = False\n"
        "    n = len(test_data) - len(_excluded)   # the denominator drops excluded_gold_error items\n"
        "    assert n > 0, 'every item excluded_gold_error - the bundle is broken, not the model'\n"
        "    acc, vrate = sum(correct) / n, sum(valid) / n\n"
        "    _scored = [it for it in items if not it['excluded']]\n"
        "    _hn = {h: [it for it in _scored if it['hardness'] == h] for h in HARDNESS_KEYS}\n",
        'denominator + hardness keys')
    sc = replace_once(
        sc,
        "        'run_name': RUN_NAME, 'condition': job['eval_cond'], 'model_id': job['model_id'],\n",
        "        'run_name': RUN_NAME,\n"
        "        'condition': ('bird_en' if job['eval_cond'] == 'bird' else job['eval_cond']),\n"
        "        'model_id': job['model_id'],\n",
        'condition value')
    sc = replace_once(
        sc,
        "        'test_file': ctx['TEST_JSON'], 'n_items': n,\n",
        "        'test_file': ctx['TEST_JSON'], 'n_items': n, 'n_total': len(test_data),\n"
        "        'excluded_gold_error': len(_excluded), 'excluded_ids': _excluded,\n"
        "        'query_timeout_s': QUERY_TIMEOUT_S,\n",
        'summary exclusion fields')
    sc = replace_once(
        sc,
        "    for h in ('easy', 'medium', 'hard', 'extra'):\n",
        "    if _excluded:\n"
        "        print(f'excluded_gold_error: {len(_excluded)} item(s) dropped from the '\n"
        "              f'denominator: {_excluded}')\n"
        "    for h in HARDNESS_KEYS:\n",
        'print hardness keys')
    sc = replace_once(
        sc,
        "            'EVALUATION RESULTS — ' + job['eval_cond'].upper() + ' test condition\\n'\n"
        "            '========================================================\\n'\n"
        "            'Written by new/LF_eval_colab.ipynb. Files per run <name>:\\n'\n"
        "            '  preds_<name>.sql          one predicted SQL per line, test.json order\\n'\n"
        "            '  <name>.generations.jsonl  raw model outputs (checkpoint; enables resume)\\n'\n"
        "            '  <name>.items.jsonl        per-item: question, gold, pred, valid, correct, hardness\\n'\n"
        "            '  <name>.summary.json       config + metrics + per-item correct/valid vectors\\n'\n"
        "            '  results_summary.csv       one row per run, rebuilt from the summary JSONs\\n'\n"
        "            'Run names end with the TEST condition; the train_condition column says where\\n'\n"
        "            'the fine-tune was trained (they differ for transfer runs).\\n', encoding='utf-8')\n",
        "            'EVALUATION RESULTS - BIRD Mini-Dev transfer run (condition bird_en)\\n'\n"
        "            '========================================================\\n'\n"
        "            'Written by BIRD_RUN.ipynb (bird-v1, frozen eval-v3.2 science). Files per run <name>:\\n'\n"
        "            '  preds_<name>.sql          one predicted SQL per line, test.json order\\n'\n"
        "            '  <name>.generations.jsonl  raw model outputs (checkpoint; enables resume)\\n'\n"
        "            '  <name>.items.jsonl        per-item: question, gold, pred, valid, correct,\\n'\n"
        "            '                            hardness (BIRD difficulty), excluded flag\\n'\n"
        "            '  <name>.summary.json       config + metrics + per-item correct/valid vectors\\n'\n"
        "            '  results_summary_bird.csv  one row per run, rebuilt from the summary JSONs\\n'\n"
        "            'Gold queries that error or exceed the 30s timeout are excluded_gold_error:\\n'\n"
        "            'dropped from the denominator, counted in the summary. Run names end _bird500;\\n'\n"
        "            'train_condition says where the fine-tune was trained. These results NEVER\\n'\n"
        "            'feed the Spider results_summary_all.csv.\\n', encoding='utf-8')\n",
        'results README')
    return sc


def patch_csv():
    cs = cell_src(NB_MIN['cells'][CELL_CSV])
    cs = replace_once(
        cs,
        "# Rebuilds each condition's results_summary.csv AND the master results_summary_all.csv from\n"
        "# every *.summary.json (the JSONs are the source of truth). Heals rows lost to disconnects.\n",
        "# Rebuilds results/bird/results_summary_bird.csv from every *.summary.json in\n"
        "# results/bird/ (the JSONs are the source of truth). Heals rows lost to disconnects.\n"
        "# The Spider CSVs (per-condition results_summary.csv and results_summary_all.csv)\n"
        "# are NEVER written by this notebook - that is the bird isolation rule.\n",
        'csv cell comment')
    cs = replace_once(
        cs,
        "               'scored_utc', 'prompt_version', 'notebook_version', 'gpu']\n",
        "               'scored_utc', 'prompt_version', 'notebook_version', 'gpu',\n"
        "               'excluded_gold_error']   # bird addition: count of gold-dropped items\n",
        'csv header')
    cs = replace_once(
        cs,
        "            'notebook_version': _s.get('notebook_version', ''), 'gpu': _s.get('gpu', '')}\n",
        "            'notebook_version': _s.get('notebook_version', ''), 'gpu': _s.get('gpu', ''),\n"
        "            'excluded_gold_error': _s.get('excluded_gold_error', '')}\n",
        'csv row field')
    cs = replace_once(
        cs,
        "    for _c in CONDS:\n",
        "    for _c in ('bird',):   # bird only: this notebook never globs the Spider folders\n",
        'csv conds loop')
    cs = replace_once(
        cs,
        "        with open(_dir / 'results_summary.csv', 'w', newline='', encoding='utf-8') as _f:\n",
        "        with open(_dir / 'results_summary_bird.csv', 'w', newline='', encoding='utf-8') as _f:\n",
        'csv file name')
    cs = replace_once(
        cs,
        "    _all.sort(key=lambda r: str(r['scored_utc']))\n"
        "    with open(RESULTS_ROOT / 'results_summary_all.csv', 'w', newline='', encoding='utf-8') as _f:\n"
        "        _w = csv.DictWriter(_f, fieldnames=_CSV_HEADER, extrasaction='ignore')\n"
        "        _w.writeheader(); _w.writerows(_all)\n"
        "    print(f'results CSVs rebuilt: {len(_all)} run(s) total across {len(CONDS)} conditions.')\n",
        "    # BIRD results NEVER touch the Spider CSVs: no results_summary_all.csv write here.\n"
        "    # The Spider runners' own rebuild loops over their four conditions only, so they\n"
        "    # can never see results/bird/ either. Isolation holds from both sides.\n"
        "    print(f'bird results CSV rebuilt: {len(_all)} run(s) in '\n"
        "          f'{RESULTS_ROOT / \"bird\" / \"results_summary_bird.csv\"}')\n",
        'no all-csv write')
    return cs


def patch_train():
    tr = cell_src(NB_MIN['cells'][CELL_TRAIN])
    tr = replace_once(tr, '"trained_by": "RUN_ministral3.ipynb",',
                      '"trained_by": "BIRD_RUN.ipynb",', 'trained_by (dead under EVAL_ONLY)')
    return tr


OLD_DRIVER_COMMENT = (
    "# One model at a time, screen order; a block finishes before the next model starts.\n"
    "# Per model: base eval welsh -> base eval english (same load) -> train welsh -> eval welsh\n"
    "# adapter -> train english -> eval english adapter. Every step done-skips on its summary\n"
    "# file, so rerunning this colab any time (next CU cycle included) only does missing work."
)
NEW_DRIVER_COMMENT = (
    "# One model at a time, winner-first; a block finishes before the next model starts.\n"
    "# Per model: base eval on bird500 -> english adapter on bird500 -> welsh adapter on\n"
    "# bird500 (the spec order). Trains SKIP on their banked grid summaries and EVAL_ONLY is\n"
    "# the mechanical backstop, so this runner can never start a train. Every step done-skips\n"
    "# on its summary file, so rerunning this colab any time only does missing work."
)


def patch_driver():
    drv = cell_src(NB_MIN['cells'][CELL_DRIVER])
    drv = replace_once(drv, '= THE NIGHT DRIVER =', '= THE BIRD DRIVER (evals only) =',
                       'driver banner')
    drv = replace_once(drv, OLD_DRIVER_COMMENT, NEW_DRIVER_COMMENT, 'driver comment')
    drv = replace_once(drv, "_st = run_train_job(_mkey, _tc)",
                       "_st = ('skip (EVAL_ONLY: bird runner never trains)' "
                       "if EVAL_ONLY else run_train_job(_mkey, _tc))", 'train call guard')
    drv = replace_once(drv, 'RUN_ministral3.ipynb block report, written',
                       'BIRD_RUN.ipynb block report, written', 'report header')
    drv = replace_once(drv, 'run_report_ministral3.txt', 'run_report_bird.txt', 'report file name')
    return drv


# ----------------------------------------------------------------------------------------------
# Fresh cells: titles, notes, preflight driver
# ----------------------------------------------------------------------------------------------

RUN_TITLE = f"""\
# BIRD_RUN - BIRD Mini-Dev transfer runner ({BUILDER_VERSION})

Run BIRD_PREFLIGHT.ipynb first: this runner refuses to start without its ALL CLEAN gate
file. Then click Run all and walk away. No input() anywhere. ONE tab only. The bird runner
has its own session lock and only writes results/bird/, so it never collides with the
Spider grid or transfer runners.

Eval-only, on the BIRD Mini-Dev benchmark (500 English items, bundle
v2/benchmarks/bird_minidev_en, no evidence field, BIRD's own difficulty labels).
Core six, winner-first, everything 4-bit NF4 on an L4:

1. Ministral-3-8B base
2. Ministral-3-8B english adapter (Spider-trained)
3. Ministral-3-8B welsh adapter (Spider-trained)
4. Qwen3.5-9B base
5. Qwen3.5-9B english adapter
6. Qwen3.5-9B welsh adapter

The extension tier (gemma12b trio, then the 4b-class trios) is OFF by default; enable it
in the config cell only when the core six are banked and CU remains.

Gold queries that error or exceed the 30s timeout are excluded_gold_error: dropped from
the denominator, counted in the summary. Results land in v2/results/bird/ with run names
like Ministral-3-8B-Instruct-2512_english_full_lf_bird500, one row per run in
results_summary_bird.csv (condition bird_en). The Spider CSVs are never touched.

Rerunning a finished colab does nothing; a killed one resumes from its generation
checkpoints. Report: v2/results/run_report_bird.txt, then the runtime releases itself so
a finished night stops spending compute units.

Generated by v2/build_bird_notebooks.py ({BUILDER_VERSION}). Never hand-edit; edit the
builder and regenerate.
"""

RUN_NOTES = """\
## Notes

- Done-skip keys: `v2/results/bird/<run>.summary.json`. Adapters come straight from
  `v2/fine tune models/` - nothing is trained here.
- OOM: the driver halves the batch size and resumes the same eval from its checkpoint.
- excluded_gold_error: an item whose GOLD query errors or exceeds the 30s timeout is
  flagged, dropped from the denominator and counted in the summary (`excluded_ids` has
  the item indices). A prediction timeout is simply incorrect.
- hardness in items.jsonl is BIRD's own difficulty label (simple/moderate/challenging);
  the summary's accuracy_by_hardness uses the same keys. The CSV's easy/medium/hard/extra
  columns stay empty on bird rows by design.
- Loader tripwire (run-v9): an eval load that is not on the unsloth stack is deferred
  (`loader_fallback` in the report), never generated or scored. Rerun later to retry.
- Base run names end `_bird500_4bit`; adapter runs have exactly one valid stack, so their
  names never carry a precision suffix (frozen eval-v3 naming).
- McNemar: base vs FT on bird is paired by construction (same 500 items); the summaries
  carry the per-item correct/valid vectors plus excluded_ids to mask.
"""

PREFLIGHT_TITLE = f"""\
# BIRD_PREFLIGHT - the gate for the BIRD Mini-Dev transfer run ({BUILDER_VERSION})

One Run all on an L4, about 15-20 min, then STOP and read the verdict. Checks, in order:

1. bundle integrity: 500 items, every db_id resolves to a local database and a schema
   that renders through render_ddl, every difficulty label known
2. gold self-check: all 500 gold queries execute under the 30s timeout and self-score
   1.0000; failures become the excluded_gold_error list (over 25 = stop: that is a
   bundle problem, not BIRD)
3. prompt-length audit: all 500 p1 prompts rendered and tokenised for both core models;
   the max must fit MAX_SEQ_LENGTH (the eval-only context bump, stamped in the gate file)
   with room for MAX_NEW_TOKENS
4. model + adapter smoke: the six core model/adapter paths exist and every
   adapter_config base matches its model, then Ministral-3-8B base loads 4-bit on the
   unsloth stack and 3 throwaway generations produce non-empty SQL
5. on FULL success only: v2/results/bird/PREFLIGHT_ALL_CLEAN.txt is written (the gate
   file BIRD_RUN.ipynb requires), and the runtime releases itself

Any failure = loud error, no gate file, and BIRD_RUN refuses to start, so a broken setup
cannot spend GPU money. Fix, then Run all again.

Generated by v2/build_bird_notebooks.py ({BUILDER_VERSION}). Never hand-edit; edit the
builder and regenerate.
"""

PREFLIGHT_NOTES = """\
## Notes

- This notebook writes exactly one file, and only on full success:
  `v2/results/bird/PREFLIGHT_ALL_CLEAN.txt` (timestamp, counts, context bump, the
  excluded_gold_error list, adapter verification lines). No result files, no CSVs.
- If the bundle databases are missing, the likely cause is Drive still syncing the
  1.4 GB from the build machine: wait a few minutes and Run all again.
- The gold check and the runner's scorer use the same run_query (same 30s timeout), so
  the excluded list here is what the runs will see.
- Rerunning after ALL CLEAN just rewrites the gate file with a fresh timestamp.
"""

PREFLIGHT_DRIVER = """\
# ============================== PREFLIGHT DRIVER (the gate) ==============================
# Order: everything cheap and fatal runs before anything slow. Any uncaught failure stops
# the notebook and the gate file is NOT written - which is exactly what keeps BIRD_RUN
# from spending money on a broken setup.
assert EVALS_ALLOWED_HERE, (
    'preflight runs on an L4 (every bird eval is L4-locked, same as the whole project): '
    'Runtime > Change runtime type > L4, then Run all again.')

GATE_PATH = RESULTS_ROOT / 'bird' / 'PREFLIGHT_ALL_CLEAN.txt'
_gate_lines = []
def _ok(line):
    print('OK  ' + line)
    _gate_lines.append(line)

# ---- 1. bundle integrity ----
with heartbeat('bird bundle copy'):
    ctx = get_ctx('bird')
test_data = ctx['test_data']
assert len(test_data) == 500, f'expected 500 items, got {len(test_data)}'
_dbs = sorted({ex['db_id'] for ex in test_data})
for _db in _dbs:
    _p = ctx['LOCAL_DB'] / _db / (_db + '.sqlite')
    assert _p.exists(), (f'database missing from the local copy: {_p} - if the bundle was '
                         'built recently, Drive may still be syncing it; wait and rerun.')
    assert _db in ctx['DDL'] and ctx['DDL'][_db].strip(), f'DDL failed to render for {_db}'
for _k, _ex in enumerate(test_data):
    assert _ex.get('difficulty') in HARDNESS_KEYS, (
        f'item {_k}: difficulty {_ex.get("difficulty")!r} not in {HARDNESS_KEYS}')
_ok(f'bundle: 500 items, {len(_dbs)} databases local, DDL renders for all, difficulty '
    f'labels all in {HARDNESS_KEYS}')

# ---- 2. gold self-check (the same run_query and 30s timeout the runs will use) ----
_t0, _excl = time.time(), []
for _i, _ex in enumerate(test_data):
    _dbp = ctx['LOCAL_DB'] / _ex['db_id'] / (_ex['db_id'] + '.sqlite')
    _rows, _err = run_query(_dbp, _ex['query'])
    if _err is not None:
        _excl.append((_i, _ex['db_id'], str(_err)[:120]))
    else:
        assert results_match(_rows, _rows, _ex['query']), f'gold self-compare failed on item {_i}'
    if (_i + 1) % 100 == 0:
        print(f'  gold {_i + 1}/500 ({time.time() - _t0:.0f}s)')
assert len(_excl) <= 25, (
    f'{len(_excl)} gold queries failed - too many. That is a BUNDLE problem (paths, copy, '
    'conversion), not BIRD. Stop and investigate:\\n' +
    '\\n'.join(f'  #{_i} [{_db}] {_e}' for _i, _db, _e in _excl))
_ok(f'gold self-check: {500 - len(_excl)}/500 executed clean and self-scored 1.0000; '
    f'{len(_excl)} item(s) will be excluded_gold_error')
for _i, _db, _e in _excl:
    print(f'    excluded #{_i} [{_db}] {_e}')
    _gate_lines.append(f'  excluded #{_i} [{_db}] {_e}')

# ---- 3. prompt-length audit (both core tokenizers; CPU-side, no model load) ----
from transformers import AutoTokenizer
for _mkey in ('ministral3_8b', 'qwen35_9b'):
    _mid = MODELS[_mkey]['model_id']
    _tokz = AutoTokenizer.from_pretrained(_mid)
    _lens = sorted(len(_tokz(to_chat_text(_tokz, build_prompt(ctx, _ex['db_id'], _ex['question'])),
                             add_special_tokens=False)['input_ids']) for _ex in test_data)
    _mx = _lens[-1]
    print(f'  {_mkey}: prompt tokens min {_lens[0]} / median {_lens[len(_lens) // 2]} / '
          f'p95 {_lens[int(0.95 * (len(_lens) - 1))]} / max {_mx}')
    assert _mx + MAX_NEW_TOKENS <= MAX_SEQ_LENGTH, (
        f'{_mkey}: longest prompt {_mx} + {MAX_NEW_TOKENS} new tokens does not fit '
        f'MAX_SEQ_LENGTH={MAX_SEQ_LENGTH}. Raise the bump in the BUILDER and regenerate '
        'both bird notebooks (never hand-edit).')
    _ok(f'prompt audit {_mkey}: max {_mx} + {MAX_NEW_TOKENS} <= MAX_SEQ_LENGTH={MAX_SEQ_LENGTH}')
    del _tokz
_ok(f'context bump stamped: MAX_SEQ_LENGTH={MAX_SEQ_LENGTH} (eval-only; nothing trains here)')

# ---- 4. model + adapter smoke ----
# cheap path asserts first (all six core targets), then the one real load
for _mkey in ('ministral3_8b', 'qwen35_9b'):
    _M = MODELS[_mkey]
    for _tc in ('english', 'welsh'):
        _run_dir = f"{NEW_DIR}/{MODELS_DIR_NAME}/{_M['display']}_{_tc}_full_lf"
        _cfgp = f'{_run_dir}/adapter/adapter_config.json'
        assert os.path.isfile(_cfgp), 'adapter missing: ' + _cfgp
        _b = json.load(open(_cfgp, encoding='utf-8')).get('base_model_name_or_path') or ''
        _bc = _b
        for _suf in ('-unsloth-bnb-4bit', '-bnb-4bit'):
            if _bc.endswith(_suf):
                _bc = _bc[:-len(_suf)]
        assert _bc.casefold() == _M['model_id'].casefold(), (
            f'{_mkey} {_tc}: adapter base {_b!r} does not match {_M["model_id"]!r} '
            '- wrong adapter folder? Never run a mismatched pair.')
        _ok(f'adapter verified: {_M["display"]}_{_tc}_full_lf (base matches {_M["model_id"]})')
    _ok(f'base repo on record: {_M["model_id"]}')

_info = resolve_model(MODELS['ministral3_8b']['model_id'])
print('smoke: loading Ministral-3-8B base 4-bit on the unsloth stack...')
with heartbeat('preflight smoke load'):
    _model, _tokenizer, _tok, _loader = load_model_for(dict(_info, run_name='', eval_cond='bird'))
assert _loader == 'unsloth', f'smoke load came back on loader {_loader!r}'
_idx = sorted(range(len(test_data)),
              key=lambda i: len(test_data[i]['question']) + len(ctx['DDL'][test_data[i]['db_id']]))[:3]
for _i in _idx:
    _txt = to_chat_text(_tokenizer, build_prompt(ctx, test_data[_i]['db_id'], test_data[_i]['question']))
    _enc = _tok(_txt, return_tensors='pt', add_special_tokens=False).to(_model.device)
    with torch.inference_mode():
        _out = _model.generate(**_enc, max_new_tokens=128, do_sample=False,
                               pad_token_id=_tok.pad_token_id)
    _gen = _tok.decode(_out[0][_enc['input_ids'].shape[1]:], skip_special_tokens=True)
    _pred = extract_sql(_gen)
    assert _pred, f'smoke generation {_i} produced no extractable SQL: {_gen[:160]!r}'
    print(f'  smoke #{_i} [{test_data[_i]["db_id"]}]: {_pred[:100]}')
_mx2 = max(len(_tok(to_chat_text(_tokenizer, build_prompt(ctx, _ex['db_id'], _ex['question'])),
                    add_special_tokens=False)['input_ids']) for _ex in test_data)
assert _mx2 + MAX_NEW_TOKENS <= MAX_SEQ_LENGTH, (
    f'loaded-tokenizer max prompt {_mx2} + {MAX_NEW_TOKENS} breaks MAX_SEQ_LENGTH={MAX_SEQ_LENGTH}')
_ok(f'smoke: min8b loaded via unsloth, 3/3 generations produced SQL; loaded-tokenizer '
    f'max prompt {_mx2} fits')
del _model, _tokenizer, _tok
free_arm('preflight smoke')

# ---- 5. the gate file (reached only if every check above passed) ----
import datetime as _dt
_gate_txt = ['PREFLIGHT ALL CLEAN - ' + NOTEBOOK_VERSION,
             'written ' + _dt.datetime.now(_dt.timezone.utc).isoformat(),
             f'items 500 | databases {len(_dbs)} | excluded_gold_error {len(_excl)}',
             f'context bump MAX_SEQ_LENGTH={MAX_SEQ_LENGTH} | MAX_NEW_TOKENS={MAX_NEW_TOKENS}',
             ''] + _gate_lines
GATE_PATH.parent.mkdir(parents=True, exist_ok=True)
GATE_PATH.write_text('\\n'.join(_gate_txt) + '\\n', encoding='utf-8')
print()
print('#' * 78)
print('PREFLIGHT ALL CLEAN - gate file written:', GATE_PATH)
print('Start BIRD_RUN.ipynb (its own tab, L4 GPU) whenever you like.')
print('#' * 78)

if QUIT_RUNTIME_WHEN_DONE:
    print('QUIT_RUNTIME_WHEN_DONE: releasing this Colab runtime now to stop CU spend. '
          'The verdict above and the gate file on Drive both survive.')
    try:
        from google.colab import runtime as _rt
        _rt.unassign()
    except Exception as _e:
        print('could not release the runtime automatically:', _e)
"""


# ----------------------------------------------------------------------------------------------
# Assembly
# ----------------------------------------------------------------------------------------------

def strip_outputs(cells):
    for c in cells:
        if c['cell_type'] == 'code':
            c['outputs'] = []
            c['execution_count'] = None
    return cells


def assert_parses(cells, name):
    # every code cell must parse as plain Python, except cells carrying IPython magics
    # (the install cell's !pip / !git lines) which CPython's ast cannot represent
    for i, c in enumerate(cells):
        if c['cell_type'] != 'code':
            continue
        src = cell_src(c)
        if any(l.lstrip().startswith(('!', '%')) for l in src.splitlines()):
            continue
        try:
            ast.parse(src)
        except SyntaxError as e:
            raise AssertionError(f'{name}: cell {i} no longer parses: {e}')


def build_run():
    nb = load_nb(SKELETON)
    cells = nb['cells']
    set_src(cells[CELL_TITLE], RUN_TITLE)
    set_src(cells[CELL_CONFIG], patch_config('BIRD_RUN.ipynb'))
    set_src(cells[CELL_GUARDS], patch_guards('bird', 'BIRD_RUN.ipynb', with_gate=True))
    set_src(cells[CELL_MOUNT], patch_mount())
    set_src(cells[CELL_NAMING], patch_naming())
    set_src(cells[CELL_SCORE], patch_scoring())
    set_src(cells[CELL_CSV], patch_csv())
    set_src(cells[CELL_TRAIN], patch_train())
    set_src(cells[CELL_DRIVER], patch_driver())
    set_src(cells[CELL_NOTES], RUN_NOTES)
    strip_outputs(cells)
    assert_parses(cells, 'BIRD_RUN')
    return nb


def build_preflight():
    nb = load_nb(SKELETON)
    src = nb['cells']
    cells = [
        md_cell(PREFLIGHT_TITLE),
        code_cell(patch_config('BIRD_PREFLIGHT.ipynb')),
        code_cell(patch_guards('bird_preflight', 'BIRD_PREFLIGHT.ipynb', with_gate=False)),
        src[3],                      # install (pinned stack, identical to the runner)
        src[4],                      # spider hardness + execution primitives (run_query et al)
        code_cell(patch_mount()),    # mount + bundles, bird guards
        src[6],                      # gpu check + load/generate functions
        src[7],                      # loader tripwire
        src[8],                      # download heartbeat + free_arm
        code_cell(patch_naming()),   # eval naming (resolve_model for the adapter checks)
        code_cell(PREFLIGHT_DRIVER),
        md_cell(PREFLIGHT_NOTES),
    ]
    nb['cells'] = strip_outputs(cells)
    assert_parses(nb['cells'], 'BIRD_PREFLIGHT')
    return nb


def main():
    OUT_DIR.mkdir(exist_ok=True)
    src_sha = hashlib.sha256(SKELETON.read_bytes()).hexdigest()[:16]
    note = [f'BUILD_NOTE - BIRD Mini-Dev notebooks, builder {BUILDER_VERSION}, built {BUILD_DATE}',
            '',
            'Built to v2/SPEC bird run.md. Skeleton: notebooks run-v11/RUN_ministral3.ipynb',
            f'(sha256[:16]={src_sha}), every cell carried verbatim except the anchored patches',
            'listed in the builder docstring; MODELS entries merged from all three run-v11',
            'family notebooks; repo ids and adapter paths asserted against',
            'results_summary_all.csv (never guessed). Bundle: benchmarks/bird_minidev_en',
            '(build_bird_bundle.py, step 0).',
            '']
    for name, builder in (('BIRD_PREFLIGHT.ipynb', build_preflight),
                          ('BIRD_RUN.ipynb', build_run)):
        nb = builder()
        out_path = OUT_DIR / name
        payload = json.dumps(nb, ensure_ascii=False, indent=1) + '\n'
        prev = out_path.read_text(encoding='utf-8') if out_path.exists() else None
        status = 'unchanged' if prev == payload else ('rewritten' if prev is not None else 'created')
        if status != 'unchanged':
            out_path.write_text(payload, encoding='utf-8', newline='\n')
        out_sha = hashlib.sha256(out_path.read_bytes()).hexdigest()[:16]
        note.append(f'  {name}  sha256[:16]={out_sha}')
        print(f'{name}: {status}')
    note += ['',
             'Run order for Aled: BIRD_PREFLIGHT first (Run all on an L4, ~15-20 min, read the',
             'verdict; on ALL CLEAN it writes results/bird/PREFLIGHT_ALL_CLEAN.txt and releases',
             'its runtime). Then BIRD_RUN in its own tab (L4, Run all, close the tab; Pro plus',
             'background execution keeps it alive). BIRD_RUN refuses to start without the gate',
             'file. Rerun any time, done work skips. Report: v2/results/run_report_bird.txt.',
             '',
             'Determinism: rerun this builder and both notebooks must print unchanged.']
    (OUT_DIR / 'BUILD_NOTE.txt').write_text('\n'.join(note) + '\n', encoding='utf-8', newline='\n')
    print('BUILD_NOTE.txt written. Output folder:', OUT_DIR)


if __name__ == '__main__':
    main()
