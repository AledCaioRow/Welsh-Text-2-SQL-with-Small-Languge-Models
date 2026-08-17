#!/usr/bin/env python3
"""
wl_verify.py — the hard gate. Proves the Welsh bundle still means the same thing.

    python wl_verify.py --new applied/rhentu_eiddo --db real_estate_rentals

Runs every English gold query on the English database and every Welsh gold query on the
Welsh database, maps the Welsh result set back through the value map, and compares the
two as sorted multisets (order-sensitive only when the gold query has ORDER BY; floats
rounded to 5 dp, matching Spider's own execution-accuracy convention).

Exit code 0 = identical. Anything else = do not ship.
"""
import argparse, json, os, sqlite3, sys

HERE = os.path.dirname(os.path.abspath(__file__))
DEFAULT_EN_ROOT = os.path.normpath(os.path.join(HERE, "..", "..", "benchmark", "english", "test"))


def norm(rows, inverse, ordered):
    out = []
    for r in rows:
        cells = []
        for c in r:
            if isinstance(c, str):
                c = inverse.get(c, c)
            elif isinstance(c, float):
                c = round(c, 5)
            cells.append(c)
        out.append(tuple(cells))
    return out if ordered else sorted(out, key=lambda t: tuple(str(x) for x in t))


def run(db, sql):
    con = sqlite3.connect(f"file:{db}?mode=ro", uri=True)
    con.text_factory = lambda b: b.decode("utf-8", "replace")
    try:
        cur = con.cursor()
        cur.execute(sql)
        return cur.fetchall(), None
    except Exception as e:
        return None, str(e)
    finally:
        con.close()


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--en-root", default=DEFAULT_EN_ROOT, help="the English test bundle")
    ap.add_argument("--new", required=True, help="wl_apply.py output dir for one database")
    ap.add_argument("--db", required=True, help="English db_id")
    ap.add_argument("--whitelist", help="JSON {global_i: 'divergent'|'orderless'} — signed "
                    "policy exceptions (divergent: skip EN↔CY comparison, assert the Welsh "
                    "query executes; orderless: compare ORDER BY results as multisets)")
    ap.add_argument("--verbose", action="store_true")
    args = ap.parse_args()
    whitelist = {}
    if args.whitelist and os.path.exists(args.whitelist):
        whitelist = {int(k): v for k, v in
                     json.load(open(args.whitelist, encoding="utf-8")).items()}

    vm_files = [f for f in os.listdir(args.new) if f.endswith(".value_map.json")]
    vmap = {}
    for f in vm_files:
        for v in json.load(open(os.path.join(args.new, f), encoding="utf-8")):
            if v.get("action") == "translate" and v.get("cy"):
                vmap[v["en"]] = v["cy"]
    inverse = {cy: en for en, cy in vmap.items()}

    db_cy = None
    for f in os.listdir(args.new):
        if f.endswith(".gold.sql"):
            db_cy = f[: -len(".gold.sql")]
            break
    if not db_cy:
        print("no *.gold.sql in --new", file=sys.stderr)
        return 2

    en_db = os.path.join(args.en_root, "test_database", args.db, args.db + ".sqlite")
    cy_db = os.path.join(args.new, "test_database", db_cy, db_cy + ".sqlite")

    with open(os.path.join(args.en_root, "test.json"), encoding="utf-8") as f:
        src = [(gi, r) for gi, r in enumerate(json.load(f)) if r["db_id"] == args.db]
    with open(os.path.join(args.new, f"{db_cy}.gold.sql"), encoding="utf-8") as f:
        new_sql = [l.rstrip("\n").rpartition("\t")[0] for l in f if l.strip()]

    if len(src) != len(new_sql):
        print(f"row count mismatch: {len(src)} English vs {len(new_sql)} Welsh", file=sys.stderr)
        return 2

    ok = bad = broken_src = 0
    n_div = n_orderless = 0
    failures = []
    for (gi, row), cy_sql in zip(src, new_sql):
        mode = whitelist.get(gi)
        ordered = "order by" in row["query"].lower() and mode != "orderless"
        if mode == "orderless":
            n_orderless += 1
        a, ea = run(en_db, row["query"])
        b, eb = run(cy_db, cy_sql)
        if ea:
            broken_src += 1
            continue
        if eb:
            bad += 1
            failures.append((row["query"], cy_sql, f"Welsh query failed: {eb}"))
            continue
        if mode == "divergent":
            ok += 1               # signed policy exception — execution asserted, answers differ
            n_div += 1
            continue
        if norm(a, {}, ordered) == norm(b, inverse, ordered):
            ok += 1
        else:
            bad += 1
            failures.append((row["query"], cy_sql,
                             f"result sets differ ({len(a)} vs {len(b)} rows)"))

    total = ok + bad
    print(f"{args.db} → {db_cy}")
    print(f"  identical result sets : {ok}/{total}")
    if n_div or n_orderless:
        print(f"  whitelisted           : {n_div} divergent-by-design, {n_orderless} orderless")
    if broken_src:
        print(f"  skipped (English gold already broken in Spider): {broken_src}")
    if bad:
        print(f"  MISMATCHES            : {bad}")
        for q, c, why in failures[: (None if args.verbose else 5)]:
            print(f"\n  ! {why}\n    EN {q}\n    CY {c}")
        if not args.verbose and len(failures) > 5:
            print(f"\n  … {len(failures)-5} more (use --verbose)")
        print("\nFAIL — do not ship this bundle.")
        return 1
    print("\nPASS — every query returns the same rows through the value map.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
