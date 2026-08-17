#!/usr/bin/env python3
"""
wl_apply.py — take the export downloaded from the UI and build the new Welsh bundle.

    python wl_apply.py --export rhentu_eiddo.export.json [--out applied]

Applies the explicit per-occurrence edits verbatim:
    cells      UPDATE "<table>" SET "<col>" = ? WHERE rowid = ?
    questions  whole-text replacement, by global index i
    gold SQL   whole-text replacement, by global index i

It REFUSES if any `before` no longer matches the source — the export was made
against a bundle that has moved. Nothing is written in place; the output goes
under --out. Run wl_verify.py afterwards; its exit code is the gate.
"""
import argparse, json, os, shutil, sqlite3, sys
from collections import defaultdict

HERE = os.path.dirname(os.path.abspath(__file__))
DEFAULT_EN_ROOT = os.path.normpath(os.path.join(HERE, "..", "..", "benchmark", "english", "test"))
DEFAULT_CY_ROOT = os.path.normpath(os.path.join(HERE, "..", "..", "benchmark", "welsh", "test"))


def fail(msg):
    print("REFUSING: " + msg, file=sys.stderr)
    sys.exit(2)


def apply_cells(src_db, dst_db, cell_edits):
    os.makedirs(os.path.dirname(dst_db), exist_ok=True)
    shutil.copyfile(src_db, dst_db)
    con = sqlite3.connect(dst_db)
    con.text_factory = lambda b: b.decode("utf-8", "replace")
    cur = con.cursor()
    for e in cell_edits:
        cur.execute(f'SELECT "{e["column"]}" FROM "{e["table"]}" WHERE rowid = ?', (e["rowid"],))
        row = cur.fetchone()
        if row is None:
            con.close(); os.remove(dst_db)
            fail(f'{e["table"]} rowid {e["rowid"]}: row does not exist')
        if row[0] != e["before"]:
            con.close(); os.remove(dst_db)
            fail(f'{e["table"]}.{e["column"]} rowid {e["rowid"]}: source is {row[0]!r}, '
                 f'export expected {e["before"]!r} — the bundle moved under this export')
        cur.execute(f'UPDATE "{e["table"]}" SET "{e["column"]}" = ? WHERE rowid = ?',
                    (e["after"], e["rowid"]))
    con.commit()
    cur.execute("VACUUM")        # without it the English is recoverable from freed pages
    con.commit()
    con.close()


def apply_schema(dst_db, schema_edits):
    """Gated rename pass: ALTER TABLE on the new bundle only. Columns first, then tables."""
    con = sqlite3.connect(dst_db)
    cur = con.cursor()
    for e in schema_edits:
        if e.get("column"):
            cur.execute(f'ALTER TABLE "{e["table"]}" RENAME COLUMN "{e["before"]}" TO "{e["after"]}"')
    for e in schema_edits:
        if not e.get("column"):
            cur.execute(f'ALTER TABLE "{e["before"]}" RENAME TO "{e["after"]}"')
    con.commit()
    con.close()


def patch_tables_entry(cy_root, db_cy, schema_edits, out):
    """Emit the updated test_tables.json entry for this db as <db_cy>.tables.json."""
    os.makedirs(out, exist_ok=True)
    with open(os.path.join(cy_root, "test_tables.json"), encoding="utf-8") as f:
        entry = next(t for t in json.load(f) if t["db_id"] == db_cy)
    tnames = entry["table_names_original"]
    tidx = {n.lower(): i for i, n in enumerate(tnames)}
    for e in schema_edits:
        if e.get("column"):
            ti = tidx[e["table"].lower()]
            hit = False
            for pair in entry["column_names_original"]:
                if pair[0] == ti and pair[1].lower() == e["before"].lower():
                    pair[1] = e["after"]; hit = True
            if not hit:
                fail(f'schema edit: column {e["before"]} not found in tables.json for {e["table"]}')
        else:
            tnames[tidx[e["before"].lower()]] = e["after"]
    with open(os.path.join(out, f"{db_cy}.tables.json"), "w", encoding="utf-8") as f:
        json.dump(entry, f, ensure_ascii=False, indent=1)


def build_value_map(en_root, cy_root, dst_db, db_en, db_cy, table_renames=None):
    """en<->cy cell pairs, read straight off the parallel databases by rowid."""
    def tables_entry(root, db):
        with open(os.path.join(root, "test_tables.json"), encoding="utf-8") as f:
            return next(t for t in json.load(f) if t["db_id"] == db)
    cyt, ent = tables_entry(cy_root, db_cy), tables_entry(en_root, db_en)
    ren = table_renames or {}
    pairs = [(ren.get(t.lower(), t), e)
             for t, e in zip(cyt["table_names_original"], ent["table_names_original"])]
    en_db = os.path.join(en_root, "test_database", db_en, db_en + ".sqlite")
    ca = sqlite3.connect(f"file:{en_db}?mode=ro", uri=True)
    cb = sqlite3.connect(f"file:{dst_db}?mode=ro", uri=True)
    for c in (ca, cb):
        c.text_factory = lambda b: b.decode("utf-8", "replace")
    vmap, conflicts = {}, 0
    for t_cy, t_en in pairs:
        try:
            en_rows = {r[0]: r[1:] for r in ca.execute(f'SELECT rowid, * FROM "{t_en}"')}
            cy_rows = {r[0]: r[1:] for r in cb.execute(f'SELECT rowid, * FROM "{t_cy}"')}
        except sqlite3.Error as e:
            print(f"  ! value map: skipping {t_cy}: {e}", file=sys.stderr)
            continue
        for rid, er in en_rows.items():
            cr = cy_rows.get(rid)
            if cr is None or len(cr) != len(er):
                continue
            for ev, cv in zip(er, cr):
                if isinstance(ev, str) and isinstance(cv, str) and ev != cv:
                    if ev in vmap and vmap[ev] != cv:
                        conflicts += 1
                    vmap.setdefault(ev, cv)
    ca.close(); cb.close()
    if conflicts:
        print(f"  ! {conflicts} value-map conflicts (same English cell maps to two Welsh forms) "
              f"— first mapping kept; verify may report those rows", file=sys.stderr)
    return [{"en": en, "cy": cy, "action": "translate"} for en, cy in vmap.items()]


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--export", required=True,
                    help="<db_cy>.export.json OR all.exports.json (EXPORT ALL) from the UI")
    ap.add_argument("--en-root", default=DEFAULT_EN_ROOT)
    ap.add_argument("--cy-root", default=DEFAULT_CY_ROOT)
    ap.add_argument("--out", default=os.path.join(HERE, "applied"))
    args = ap.parse_args()

    with open(args.export, encoding="utf-8") as f:
        loaded = json.load(f)
    if "exports" in loaded:                      # the combined EXPORT ALL file
        rc = 0
        for ex in loaded["exports"]:
            rc = apply_one(ex, args) or rc
            print()
        print(f"{len(loaded['exports'])} databases applied. Verify each, then "
              f"`python wl_assemble.py` builds the full bundle.")
        return rc
    return apply_one(loaded, args)


def apply_one(ex, args):
    db_cy, db_en = ex["db_cy"], ex["db_en"]
    out = os.path.join(args.out, db_cy)

    # --- database cells ---
    src_db = os.path.join(args.cy_root, "test_database", db_cy, db_cy + ".sqlite")
    dst_db = os.path.join(out, "test_database", db_cy, db_cy + ".sqlite")
    apply_cells(src_db, dst_db, ex.get("cell_edits", []))

    schema_edits = ex.get("schema_edits", [])
    table_renames = {e["before"].lower(): e["after"]
                     for e in schema_edits if not e.get("column")}
    if schema_edits:
        apply_schema(dst_db, schema_edits)
        patch_tables_entry(args.cy_root, db_cy, schema_edits, out)

    # --- questions + gold sql, by global index i ---
    with open(os.path.join(args.cy_root, "test.json"), encoding="utf-8") as f:
        all_rows = json.load(f)
    q_edit = {e["i"]: e for e in ex.get("question_edits", [])}
    s_edit = {e["i"]: e for e in ex.get("sql_edits", [])}
    for i, e in q_edit.items():
        if all_rows[i]["db_id"] != db_cy:
            fail(f"question edit {i}: row belongs to {all_rows[i]['db_id']}, not {db_cy}")
        if all_rows[i]["question"] != e["before"]:
            fail(f"question {i}: source text differs from export's `before` — the bundle moved")
    for i, e in s_edit.items():
        if all_rows[i]["db_id"] != db_cy:
            fail(f"sql edit {i}: row belongs to {all_rows[i]['db_id']}, not {db_cy}")
        if all_rows[i]["query"] != e["before"]:
            fail(f"gold sql {i}: source text differs from export's `before` — the bundle moved")

    out_rows, gold_lines = [], []
    for i, row in enumerate(all_rows):
        if row["db_id"] != db_cy:
            continue
        r = dict(row)
        r["i"] = i
        if i in q_edit:
            r["question"] = q_edit[i]["after"]
        if i in s_edit:
            r["query"] = s_edit[i]["after"]
        out_rows.append(r)
        gold_lines.append(f'{r["query"]}\t{db_cy}')

    os.makedirs(out, exist_ok=True)
    with open(os.path.join(out, f"{db_cy}.test.json"), "w", encoding="utf-8") as f:
        json.dump(out_rows, f, ensure_ascii=False, indent=1)
    with open(os.path.join(out, f"{db_cy}.gold.sql"), "w", encoding="utf-8") as f:
        f.write("\n".join(gold_lines) + "\n")

    vmap = build_value_map(args.en_root, args.cy_root, dst_db, db_en, db_cy, table_renames)
    with open(os.path.join(out, f"{db_cy}.value_map.json"), "w", encoding="utf-8") as f:
        json.dump(vmap, f, ensure_ascii=False, indent=1)

    kept = sum(1 for d in ex.get("decisions", []) if d.get("keep"))
    print(f"{db_cy}  ({db_en})")
    print(f"  {len(ex.get('cell_edits', []))} database cells updated (by rowid)")
    print(f"  {len(q_edit)} questions rewritten, {len(s_edit)} gold queries rewritten")
    print(f"  {kept} words deliberately kept English")
    if schema_edits:
        print(f"  {len(schema_edits)} schema rename(s) applied — "
              f"patched tables entry written to {db_cy}.tables.json")
    print(f"  {len(vmap)} en→cy value pairs in the map")
    print(f"  written to {out}")
    print(f'\nNow run:  python wl_verify.py --en-root "{args.en_root}" --new "{out}" --db {db_en}')
    return 0


if __name__ == "__main__":
    sys.exit(main())
