# build_bird_bundle.py - step 0 of "v2/SPEC bird run.md" (bundle version bird-bundle-v1)
# ----------------------------------------------------------------------------------------------
# Converts the uploaded BIRD Mini-Dev drop (v2/minidev/MINIDEV/) into a benchmark bundle in
# the exact layout the frozen eval harness consumes:
#
#   v2/benchmarks/bird_minidev_en/test/test.json          500 items, source order preserved:
#                                                         question_id, db_id, question,
#                                                         query (BIRD's SQL), difficulty
#   v2/benchmarks/bird_minidev_en/test/test_tables.json   dev_tables.json passed through
#                                                         byte-identical
#   v2/benchmarks/bird_minidev_en/test/test_database/<db>/<db>.sqlite
#                                                         the 11 dev databases (sqlite files
#                                                         only; database_description csvs are
#                                                         not part of the bundle)
#   v2/benchmarks/bird_minidev_en/BUNDLE_NOTE.txt         deterministic manifest: source
#                                                         sha256s, sizes, counts. No dates in
#                                                         it, so a rebuild is byte-identical
#                                                         (dates live in the provenance ledger).
#
# Recorded decisions honoured here (spec section "Recorded decisions"):
#   - the per-item evidence field is DROPPED from the bundle. p1 has no slot for it; the run
#     is no-evidence by construction, same handicap for every arm.
#   - BIRD's own difficulty labels (simple/moderate/challenging) are carried per item.
#   - nothing here touches the Spider bundles, results, or CSVs.
#
# CPU only, zero CU. Runs on the build machine or in any Colab:
#   python "v2/build_bird_bundle.py"            (paths resolve relative to this file)
# Deterministic and idempotent: rerun prints unchanged/created per artefact; databases are
# skipped when the destination exists at the right size (pass --verify to re-hash them).
import hashlib
import json
import shutil
import sys
from pathlib import Path

BUNDLE_VERSION = 'bird-bundle-v1'
V2 = Path(__file__).resolve().parent
SRC = V2 / 'minidev' / 'MINIDEV'
SRC_Q = SRC / 'mini_dev_sqlite.json'
SRC_T = SRC / 'dev_tables.json'
SRC_DB = SRC / 'dev_databases'
OUT = V2 / 'benchmarks' / 'bird_minidev_en'
OUT_TEST = OUT / 'test'
OUT_DB = OUT_TEST / 'test_database'

N_EXPECTED = 500
DIFFICULTIES = ('simple', 'moderate', 'challenging')


def sha256_file(path, chunk=1 << 22):
    h = hashlib.sha256()
    with open(path, 'rb') as f:
        while True:
            b = f.read(chunk)
            if not b:
                break
            h.update(b)
    return h.hexdigest()


def copy_and_hash(src, dst, chunk=1 << 22):
    h = hashlib.sha256()
    with open(src, 'rb') as fi, open(dst, 'wb') as fo:
        while True:
            b = fi.read(chunk)
            if not b:
                break
            h.update(b)
            fo.write(b)
    return h.hexdigest()


def write_if_changed(path, payload_bytes):
    if path.exists() and path.read_bytes() == payload_bytes:
        return 'unchanged'
    status = 'rewritten' if path.exists() else 'created'
    path.write_bytes(payload_bytes)
    return status


def main():
    verify = '--verify' in sys.argv

    # ---- inputs present and sane (spec: loud assert on all three and on the 500 count) ----
    for p in (SRC_Q, SRC_T, SRC_DB):
        assert p.exists(), f'missing required input: {p}'
    items = json.loads(SRC_Q.read_text(encoding='utf-8'))
    assert len(items) == N_EXPECTED, f'expected {N_EXPECTED} Mini-Dev items, got {len(items)}'
    tables = json.loads(SRC_T.read_text(encoding='utf-8'))
    table_dbs = {t['db_id'] for t in tables}

    out_items, n_evidence = [], 0
    for k, ex in enumerate(items):
        for field in ('question_id', 'db_id', 'question', 'SQL', 'difficulty'):
            assert field in ex, f'item {k}: missing field {field!r}'
        assert ex['question'].strip(), f'item {k}: empty question'
        assert ex['SQL'].strip(), f'item {k}: empty gold SQL'
        assert ex['difficulty'] in DIFFICULTIES, \
            f'item {k}: unknown difficulty {ex["difficulty"]!r} (expected one of {DIFFICULTIES})'
        assert ex['db_id'] in table_dbs, f'item {k}: db_id {ex["db_id"]!r} not in dev_tables.json'
        db_file = SRC_DB / ex['db_id'] / (ex['db_id'] + '.sqlite')
        assert db_file.exists(), f'item {k}: no database file for db_id {ex["db_id"]!r}: {db_file}'
        if str(ex.get('evidence', '')).strip():
            n_evidence += 1
        # evidence deliberately dropped (recorded decision: p1 has no slot for it)
        out_items.append({'question_id': ex['question_id'], 'db_id': ex['db_id'],
                          'question': ex['question'], 'query': ex['SQL'],
                          'difficulty': ex['difficulty']})

    used_dbs = sorted({ex['db_id'] for ex in out_items})
    tables_covering = [t['db_id'] for t in tables if t['db_id'] in set(used_dbs)]
    assert len(tables_covering) == len(used_dbs), 'dev_tables.json does not cover every question db_id'

    # ---- emit ----
    OUT_DB.mkdir(parents=True, exist_ok=True)

    test_payload = (json.dumps(out_items, ensure_ascii=False, indent=1) + '\n').encode('utf-8')
    s1 = write_if_changed(OUT_TEST / 'test.json', test_payload)
    print(f'test.json: {s1}  ({len(out_items)} items, source order preserved, evidence dropped '
          f'on {n_evidence} items that carried it)')

    tables_bytes = SRC_T.read_bytes()
    s2 = write_if_changed(OUT_TEST / 'test_tables.json', tables_bytes)
    print(f'test_tables.json: {s2}  (dev_tables.json passthrough, {len(tables)} schemas)')

    db_rows, total = [], 0
    for db in used_dbs:
        src = SRC_DB / db / (db + '.sqlite')
        dst_dir = OUT_DB / db
        dst_dir.mkdir(exist_ok=True)
        dst = dst_dir / (db + '.sqlite')
        size = src.stat().st_size
        total += size
        if dst.exists() and dst.stat().st_size == size and not verify:
            sha = sha256_file(src)
            status = 'unchanged (size match; --verify to re-hash the copy)'
        else:
            sha = copy_and_hash(src, dst)
            if verify or not dst.exists():
                status = 'copied'
            dst_sha = sha256_file(dst)
            assert dst_sha == sha, f'{db}: copy hash mismatch ({dst_sha} vs source {sha})'
            status = 'copied + hash-verified'
        db_rows.append((db, size, sha))
        print(f'  {db + ".sqlite":34s} {size / 2**20:8.1f} MB  sha256[:16]={sha[:16]}  {status}')
    print(f'databases: {len(used_dbs)} files, {total / 2**30:.2f} GB total')

    # ---- deterministic manifest (no dates - rebuilds must be byte-identical) ----
    note = [
        f'BUNDLE_NOTE - {BUNDLE_VERSION}, generated by v2/build_bird_bundle.py. Never hand-edit.',
        '',
        'BIRD Mini-Dev (SQLite split) converted to the v2 benchmark bundle layout.',
        'Source drop: v2/minidev/MINIDEV/ (bird-bench Mini-Dev release; provenance ledger has',
        'the download record). Questions and gold SQL are verbatim; the per-item evidence field',
        'is dropped by recorded decision (p1 has no slot for it; the run is no-evidence by',
        f'construction - {n_evidence} of {N_EXPECTED} items carried evidence text).',
        'Difficulty labels are BIRD\'s own: simple/moderate/challenging.',
        '',
        f'test.json: {N_EXPECTED} items, source order preserved, fields question_id/db_id/'
        'question/query/difficulty',
        f'  sha256 = {hashlib.sha256(test_payload).hexdigest()}',
        f'test_tables.json: byte-identical passthrough of dev_tables.json ({len(tables)} schemas)',
        f'  sha256 = {hashlib.sha256(tables_bytes).hexdigest()}',
        '',
        'test_database/ (sqlite files only; database_description csvs are not bundle inputs):',
    ]
    for db, size, sha in db_rows:
        note.append(f'  {db}/{db}.sqlite  {size} bytes  sha256={sha}')
    note += ['',
             'Consumed by the bird-v1 notebooks (v2/build_bird_notebooks.py) as eval condition',
             "'bird'. Spider bundles, results and CSVs are untouched by this script."]
    s3 = write_if_changed(OUT / 'BUNDLE_NOTE.txt', ('\n'.join(note) + '\n').encode('utf-8'))
    print(f'BUNDLE_NOTE.txt: {s3}')
    print(f'bundle at: {OUT}')


if __name__ == '__main__':
    main()
