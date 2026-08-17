#!/usr/bin/env python3
"""
wl_extract.py — build one work package per database for the Welsh localiser UI.

Package shape is the BRIEF §2 contract: parallel schema, parallel rows addressed by
rowid, parallel questions/gold SQL, and the mechanically-derived work list (tokens
that appear on BOTH sides of the parallel corpus were carried over untranslated).

Usage (defaults point at the sibling english/test and welsh/test bundles):
    python wl_extract.py                      # all databases except aan_1
    python wl_extract.py --db rhentu_eiddo    # just one (repeatable)
    python wl_extract.py --include-aan        # force aan_1 too (17 MB — browser risk)

Writes packages/<db_cy>.json and packages/manifest.json next to this script.
"""
import argparse, csv, json, os, re, sqlite3, sys, unicodedata
from collections import Counter, defaultdict

HERE = os.path.dirname(os.path.abspath(__file__))
DEFAULT_EN_ROOT = os.path.normpath(os.path.join(HERE, "..", "..", "benchmark", "english", "test"))
DEFAULT_CY_ROOT = os.path.normpath(os.path.join(HERE, "..", "..", "benchmark", "welsh", "test"))

# word forms = runs of letters/digits, underscore is a separator (so `stamp` is
# found inside the column name `stamp_dyddiad`)
TOKEN_RE = re.compile(r"[^\W_]+", re.UNICODE)

# coincidences: strings that are words in BOTH languages, listed in the brief.
# plus every single-character token. nothing else — no judgement calls here.
STOP = {"a", "yn", "t", "i", "y", "o", "r", "ar", "am", "ei", "yr"}


def tokens(text):
    """Folded token set of a string."""
    if not text:
        return set()
    out = set()
    for m in TOKEN_RE.finditer(text):
        w = m.group(0)
        if w.isdigit() or len(w) == 1:
            continue
        out.add(w.casefold())
    return out


def surface_forms(text, counter):
    """Count original-case surface forms for display."""
    if not text:
        return
    for m in TOKEN_RE.finditer(text):
        w = m.group(0)
        if w.isdigit() or len(w) == 1:
            continue
        counter[w.casefold()][w] += 1


def load_map(cy_root):
    path = os.path.join(cy_root, "db_id_map_cy_en.csv")
    with open(path, encoding="utf-8-sig") as f:
        rows = list(csv.DictReader(f))
    return {r["db_id_cy"]: r["db_id_en"] for r in rows}


def load_tests(en_root, cy_root):
    with open(os.path.join(en_root, "test.json"), encoding="utf-8") as f:
        en = json.load(f)
    with open(os.path.join(cy_root, "test.json"), encoding="utf-8") as f:
        cy = json.load(f)
    if len(en) != len(cy):
        sys.exit(f"test.json length mismatch: {len(en)} EN vs {len(cy)} CY")
    return en, cy


def load_tables(root):
    with open(os.path.join(root, "test_tables.json"), encoding="utf-8") as f:
        return {t["db_id"]: t for t in json.load(f)}


def schema_pair(cy_entry, en_entry):
    """tables dict: cy table name -> {en_name, cols, en_cols}, aligned by order."""
    cy_t = cy_entry["table_names_original"]
    en_t = en_entry["table_names_original"]
    if len(cy_t) != len(en_t):
        raise ValueError(f"table count mismatch {len(cy_t)} vs {len(en_t)}")
    per_table_cy = defaultdict(list)
    per_table_en = defaultdict(list)
    for (ti, c), (tj, e) in zip(cy_entry["column_names_original"],
                                en_entry["column_names_original"]):
        if c == "*":
            continue
        per_table_cy[ti].append(c)
        per_table_en[tj].append(e)
    tables = {}
    for idx, (tc, te) in enumerate(zip(cy_t, en_t)):
        tables[tc] = {
            "en_name": te,
            "cols": per_table_cy[idx],
            "en_cols": per_table_en[idx],
        }
    return tables


def fetch_rows(db_path, table_names):
    """{table: {rowid: [cells...]}} plus the SELECT * column order per table."""
    con = sqlite3.connect(f"file:{db_path}?mode=ro", uri=True)
    con.text_factory = lambda b: b.decode("utf-8", "replace")
    cur = con.cursor()
    out, colorder = {}, {}
    for t in table_names:
        try:
            cur.execute(f'SELECT rowid, * FROM "{t}"')
        except sqlite3.Error as e:
            print(f"    ! cannot read table {t}: {e}", file=sys.stderr)
            continue
        cols = [d[0] for d in cur.description][1:]   # drop rowid
        colorder[t] = cols
        rows = {}
        for r in cur.fetchall():
            rows[r[0]] = list(r[1:])
        out[t] = rows
    con.close()
    return out, colorder


def build_package(db_cy, db_en, en_rows_q, cy_rows_q, cy_tables_entry, en_tables_entry,
                  en_db_path, cy_db_path):
    tables = schema_pair(cy_tables_entry, en_tables_entry)

    # --- questions (global index i is the id used everywhere in the UI) ---
    questions = [
        {"i": i, "en": er["question"], "cy": cr["question"],
         "sql_en": er["query"], "sql": cr["query"]}
        for i, er, cr in zip(en_rows_q["idx"], en_rows_q["rows"], cy_rows_q["rows"])
    ]

    # --- rows, aligned by rowid ---
    cy_data, cy_colorder = fetch_rows(cy_db_path, list(tables.keys()))
    en_name_of = {t: tables[t]["en_name"] for t in tables}
    en_data_all, en_colorder = fetch_rows(
        en_db_path, [en_name_of[t] for t in tables if t in cy_data])

    rows = {}
    for t, cy_rowmap in cy_data.items():
        en_t = en_name_of[t]
        en_rowmap = en_data_all.get(en_t, {})
        cols = cy_colorder[t]
        # map cy col -> en col by schema order
        colmap = dict(zip(tables[t]["cols"], tables[t]["en_cols"]))
        en_cols = [colmap.get(c, c) for c in cols]
        rowids = sorted(cy_rowmap.keys())
        rows[t] = {
            "cols": ["rowid"] + cols,
            "en_cols": ["rowid"] + en_cols,
            "data":    [[rid] + cy_rowmap[rid] for rid in rowids],
            "en_data": [[rid] + en_rowmap.get(rid, [None] * len(cols)) for rid in rowids],
        }

    # --- token sides (the brief's derivation, reproduced against its own numbers:
    # EN side = the English questions; CY side = everything on the Welsh side —
    # questions, gold SQL, schema identifiers and database cells. A token on both
    # sides was carried over untranslated.) ---
    en_tok, cy_tok = set(), set()
    display = defaultdict(Counter)

    for q in questions:
        en_tok |= tokens(q["en"])
        cy_tok |= tokens(q["cy"]) | tokens(q["sql"])
        for s in (q["en"], q["sql_en"], q["cy"], q["sql"]):
            surface_forms(s, display)

    for t, tinfo in tables.items():
        cy_tok |= tokens(t)
        for c in tinfo["cols"]:
            cy_tok |= tokens(c)
        for s in [t, tinfo["en_name"]] + tinfo["cols"] + tinfo["en_cols"]:
            surface_forms(s, display)

    for t, r in rows.items():
        for row in r["data"]:
            for cell in row[1:]:
                if isinstance(cell, str):
                    cy_tok |= tokens(cell)
                    surface_forms(cell, display)
        for en_row in r["en_data"]:
            for cell in en_row[1:]:
                if isinstance(cell, str):
                    surface_forms(cell, display)

    both = (en_tok & cy_tok) - STOP

    # --- occurrences for each work word ---
    def has(tok, text):
        return isinstance(text, str) and tok in tokens_cache.setdefault(text, tokens(text))
    tokens_cache = {}

    work = []
    for tok in sorted(both):
        occ = []
        for q in questions:
            if has(tok, q["en"]) or has(tok, q["cy"]):
                occ.append({"layer": "question", "id": q["i"]})
        for q in questions:
            if has(tok, q["sql_en"]) or has(tok, q["sql"]):
                occ.append({"layer": "sql", "id": q["i"]})
        for t, r in rows.items():
            cols = r["cols"][1:]
            groups = defaultdict(list)   # (col, cy_value) -> rowids
            for row, en_row in zip(r["data"], r["en_data"]):
                rid = row[0]
                for ci, c in enumerate(cols):
                    cyv, env = row[1 + ci], en_row[1 + ci]
                    if has(tok, cyv) or has(tok, env):
                        groups[(c, cyv if isinstance(cyv, str) else "")].append(rid)
            for (c, cyv), rids in sorted(groups.items()):
                occ.append({"layer": "cell", "table": t, "column": c,
                            "rowids": rids, "value": cyv})
        for t, tinfo in tables.items():
            if tok in tokens(t):
                occ.append({"layer": "schema", "table": t, "column": None})
            for c in tinfo["cols"]:
                if tok in tokens(c):
                    occ.append({"layer": "schema", "table": t, "column": c})
        if not occ:
            continue
        # display form: most common original casing, English side preferred
        forms = display.get(tok, Counter())
        w = forms.most_common(1)[0][0] if forms else tok
        work.append({"w": w, "occurrences": occ})

    stats = {
        "forms_total": len(en_tok | cy_tok),
        "forms_en_only": len(en_tok - cy_tok),
        "forms_cy_only": len(cy_tok - en_tok),
        "forms_both": len(both),
    }
    pkg = {
        "db_cy": db_cy, "db_en": db_en,
        "tables": tables, "rows": rows, "questions": questions,
        "work": work, "decided": [],
        "stats": stats,
    }
    return pkg


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--en-root", default=DEFAULT_EN_ROOT)
    ap.add_argument("--cy-root", default=DEFAULT_CY_ROOT)
    ap.add_argument("--out", default=os.path.join(HERE, "packages"))
    ap.add_argument("--db", action="append", help="db_id_cy, repeatable; default = all")
    ap.add_argument("--include-aan", action="store_true",
                    help="also build aan_1 (17 MB of paper titles — will strain the browser)")
    args = ap.parse_args()

    cy2en = load_map(args.cy_root)
    en_all, cy_all = load_tests(args.en_root, args.cy_root)
    cy_tables = load_tables(args.cy_root)
    en_tables = load_tables(args.en_root)
    os.makedirs(args.out, exist_ok=True)

    # group parallel questions per welsh db, keeping global index
    per_db = defaultdict(lambda: {"idx": [], "rows": []})
    per_db_en = defaultdict(lambda: {"idx": [], "rows": []})
    for i, (er, cr) in enumerate(zip(en_all, cy_all)):
        db_cy = cr["db_id"]
        if cy2en.get(db_cy) != er["db_id"]:
            sys.exit(f"row {i}: alignment broken — cy db {db_cy} vs en db {er['db_id']}")
        per_db[db_cy]["idx"].append(i)
        per_db[db_cy]["rows"].append(cr)
        per_db_en[db_cy]["idx"].append(i)
        per_db_en[db_cy]["rows"].append(er)

    wanted = args.db
    import datetime
    manifest = {"databases": {}, "not_built": {},
                "extracted_at": datetime.datetime.now().isoformat(timespec="seconds"),
                "source": {"cy_root": os.path.abspath(args.cy_root),
                           "en_root": os.path.abspath(args.en_root)}}
    for db_cy, db_en in sorted(cy2en.items()):
        if wanted and db_cy not in wanted:
            continue
        if db_cy == "aan_1" and not args.include_aan and not (wanted and "aan_1" in wanted):
            manifest["not_built"][db_cy] = {
                "db_en": db_en,
                "why": "17 MB of paper titles — needs per-column rules, built separately"}
            print(f"{db_cy:36s} skipped (needs per-column rules — see brief §10)")
            continue
        cy_db_path = os.path.join(args.cy_root, "test_database", db_cy, db_cy + ".sqlite")
        en_db_path = os.path.join(args.en_root, "test_database", db_en, db_en + ".sqlite")
        missing = [p for p in (cy_db_path, en_db_path) if not os.path.exists(p)]
        if missing:
            manifest["not_built"][db_cy] = {"db_en": db_en, "why": "sqlite file missing"}
            print(f"{db_cy:36s} skipped: missing {missing}", file=sys.stderr)
            continue
        try:
            pkg = build_package(
                db_cy, db_en, per_db_en[db_cy], per_db[db_cy],
                cy_tables[db_cy], en_tables[db_en], en_db_path, cy_db_path)
        except Exception as e:
            manifest["not_built"][db_cy] = {"db_en": db_en, "why": str(e)}
            print(f"{db_cy:36s} FAILED: {e}", file=sys.stderr)
            continue
        path = os.path.join(args.out, f"{db_cy}.json")
        with open(path, "w", encoding="utf-8") as f:
            json.dump(pkg, f, ensure_ascii=False, separators=(",", ":"))
        n_rows = sum(len(r["data"]) for r in pkg["rows"].values())
        manifest["databases"][db_cy] = {
            "db_en": db_en, "file": f"{db_cy}.json",
            "tables": len(pkg["tables"]), "rows": n_rows,
            "questions": len(pkg["questions"]), "words": len(pkg["work"]),
            "bytes": os.path.getsize(path),
        }
        print(f"{db_cy:36s} {len(pkg['tables']):3d} tables {n_rows:6d} rows "
              f"{len(pkg['questions']):4d} questions {len(pkg['work']):4d} work words "
              f"({os.path.getsize(path)//1024} KB)")

    with open(os.path.join(args.out, "manifest.json"), "w", encoding="utf-8") as f:
        json.dump(manifest, f, ensure_ascii=False, indent=1)
    print(f"\n{len(manifest['databases'])} packages + manifest.json written to {args.out}")


if __name__ == "__main__":
    main()
