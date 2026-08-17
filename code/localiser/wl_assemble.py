#!/usr/bin/env python3
"""
wl_assemble.py — build the complete new Welsh test benchmark from per-database applies.

    python wl_assemble.py                 # welsh/test + applied/* -> "welsh v2/test"
    python wl_assemble.py --drop-aan      # exclude aan_1 entirely (fewer questions!)

Takes the untouched bundle at ../welsh/test and overlays every database that has been
applied into applied/<db_cy>/ (the wl_apply.py output). Databases never edited pass
through byte-identical — including aan_1, which has no work package and therefore can
never be edited. The result is a full Spider-shaped test bundle:

    test.json  test_gold.sql  test_tables.json  test_database/<db>/<db>.sqlite + schema.sql
    db_id_map_cy_en.csv  value_maps/  BUNDLE_INFO.txt

Run wl_verify.py on every applied database BEFORE assembling. This script refuses an
applied folder that is incomplete, but it does not re-run the verification gate.
"""
import argparse, csv, datetime, json, os, shutil, sqlite3, sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.normpath(os.path.join(HERE, ".."))
DEFAULT_CY_ROOT = os.path.join(ROOT, "..", "benchmark", "welsh", "test")
DEFAULT_APPLIED = os.path.join(HERE, "applied")
DEFAULT_OUT = os.path.join(HERE, "assembled", "test")


def fail(msg):
    print("REFUSING: " + msg, file=sys.stderr)
    sys.exit(2)


def dump_schema(db_path, out_path):
    con = sqlite3.connect(f"file:{db_path}?mode=ro", uri=True)
    rows = con.execute(
        "SELECT sql FROM sqlite_master WHERE sql IS NOT NULL "
        "AND name NOT LIKE 'sqlite_%' ORDER BY rowid").fetchall()
    con.close()
    with open(out_path, "w", encoding="utf-8") as f:
        f.write("\n".join(r[0].rstrip(";") + ";" for r in rows) + "\n")


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--cy-root", default=DEFAULT_CY_ROOT, help="the untouched Welsh bundle")
    ap.add_argument("--applied", default=DEFAULT_APPLIED, help="wl_apply.py output directory")
    ap.add_argument("--out", default=DEFAULT_OUT)
    ap.add_argument("--drop-aan", action="store_true",
                    help="exclude aan_1 entirely (the benchmark then has fewer questions "
                         "and is NOT comparable to full-bundle runs)")
    ap.add_argument("--force", action="store_true",
                    help="DELETE the existing --out instead of archiving it")
    args = ap.parse_args()

    if os.path.exists(args.out):
        if args.force:
            shutil.rmtree(args.out)
        else:
            # archive the bundle currently in use, named by its own assembly date
            stamp = None
            bi = os.path.join(args.out, "BUNDLE_INFO.txt")
            if os.path.exists(bi):
                for line in open(bi, encoding="utf-8"):
                    if line.startswith("assembled:"):
                        stamp = line.split(":", 1)[1].strip()
                        break
            if not stamp:
                stamp = datetime.datetime.fromtimestamp(
                    os.path.getmtime(args.out)).isoformat(timespec="seconds")
            arch = os.path.join(os.path.dirname(args.out), "archive",
                                "test-" + stamp.replace(":", "-"))
            n = 1
            while os.path.exists(arch):
                n += 1
                arch = arch.rsplit("~", 1)[0] + f"~{n}"
            os.makedirs(os.path.dirname(arch), exist_ok=True)
            shutil.move(args.out, arch)
            print(f"previous bundle archived → {arch}")

    with open(os.path.join(args.cy_root, "test.json"), encoding="utf-8") as f:
        all_rows = json.load(f)

    # ---- collect applied databases ----
    applied = {}
    if os.path.isdir(args.applied):
        for db in sorted(os.listdir(args.applied)):
            d = os.path.join(args.applied, db)
            if not os.path.isdir(d):
                continue
            need = [os.path.join(d, f"{db}.test.json"),
                    os.path.join(d, f"{db}.gold.sql"),
                    os.path.join(d, "test_database", db, f"{db}.sqlite")]
            missing = [p for p in need if not os.path.exists(p)]
            if missing:
                fail(f"applied/{db} is incomplete (missing {os.path.basename(missing[0])}) — "
                     f"re-run wl_apply.py for it or remove the folder")
            applied[db] = d
    if "aan_1" in applied:
        fail("applied/aan_1 exists — aan_1 is outside this workflow (brief §10)")

    # ---- overlay question/query rows by global index ----
    replaced = {}
    for db, d in applied.items():
        with open(os.path.join(d, f"{db}.test.json"), encoding="utf-8") as f:
            for r in json.load(f):
                i = r.pop("i")
                if all_rows[i]["db_id"] != db:
                    fail(f"applied/{db} row {i} does not belong to {db} in the source bundle")
                replaced[i] = r
    out_rows, dropped = [], 0
    for i, row in enumerate(all_rows):
        if args.drop_aan and row["db_id"] == "aan_1":
            dropped += 1
            continue
        out_rows.append(replaced.get(i, row))

    os.makedirs(args.out, exist_ok=True)
    with open(os.path.join(args.out, "test.json"), "w", encoding="utf-8") as f:
        json.dump(out_rows, f, ensure_ascii=False, indent=2)
    with open(os.path.join(args.out, "test_gold.sql"), "w", encoding="utf-8") as f:
        f.write("\n".join(f'{r["query"]}\t{r["db_id"]}' for r in out_rows) + "\n")

    # ---- tables.json, with per-db patches from column/table renames ----
    with open(os.path.join(args.cy_root, "test_tables.json"), encoding="utf-8") as f:
        tables = json.load(f)
    patched = 0
    for db, d in applied.items():
        p = os.path.join(d, f"{db}.tables.json")
        if os.path.exists(p):
            with open(p, encoding="utf-8") as f:
                entry = json.load(f)
            tables = [entry if t["db_id"] == db else t for t in tables]
            patched += 1
    if args.drop_aan:
        tables = [t for t in tables if t["db_id"] != "aan_1"]
    with open(os.path.join(args.out, "test_tables.json"), "w", encoding="utf-8") as f:
        json.dump(tables, f, ensure_ascii=False, indent=2)

    # ---- databases: applied sqlite where present, byte-copy otherwise ----
    src_dbdir = os.path.join(args.cy_root, "test_database")
    dst_dbdir = os.path.join(args.out, "test_database")
    os.makedirs(dst_dbdir, exist_ok=True)
    n_copied = n_applied = 0
    for db in sorted(os.listdir(src_dbdir)):
        s = os.path.join(src_dbdir, db)
        if not os.path.isdir(s):
            continue
        if args.drop_aan and db == "aan_1":
            continue
        t = os.path.join(dst_dbdir, db)
        if db in applied:
            os.makedirs(t, exist_ok=True)
            new_db = os.path.join(applied[db], "test_database", db, f"{db}.sqlite")
            shutil.copyfile(new_db, os.path.join(t, f"{db}.sqlite"))
            dump_schema(new_db, os.path.join(t, "schema.sql"))
            n_applied += 1
        else:
            shutil.copytree(s, t)
            n_copied += 1

    # ---- value maps + the id map + provenance note ----
    vm_dir = os.path.join(args.out, "value_maps")
    os.makedirs(vm_dir, exist_ok=True)
    for db, d in applied.items():
        p = os.path.join(d, f"{db}.value_map.json")
        if os.path.exists(p):
            shutil.copyfile(p, os.path.join(vm_dir, f"{db}.value_map.json"))
    for extra in ("db_id_map_cy_en.csv", "README.txt", "README_EN.txt"):
        p = os.path.join(args.cy_root, extra)
        if os.path.exists(p):
            shutil.copyfile(p, os.path.join(args.out, extra))

    with open(os.path.join(args.out, "BUNDLE_INFO.txt"), "w", encoding="utf-8") as f:
        f.write(f"assembled: {datetime.datetime.now().isoformat(timespec='seconds')}\n"
                f"source bundle: {args.cy_root}\n"
                f"applied databases ({n_applied}): {', '.join(sorted(applied)) or '(none)'}\n"
                f"untouched databases: {n_copied}\n"
                f"tables entries patched by renames: {patched}\n"
                f"questions: {len(out_rows)}"
                + (f" (aan_1 dropped: {dropped} rows)" if args.drop_aan else "") + "\n"
                + "results measured on any other bundle version are not comparable to this one\n")

    print(f"bundle written to {args.out}")
    print(f"  {len(out_rows)} questions   {n_applied} applied dbs   {n_copied} untouched dbs"
          + (f"   aan_1 dropped ({dropped} rows)" if args.drop_aan else ""))
    if not applied:
        print("  note: no applied/ databases found — this is a faithful copy of the source bundle")
    return 0


if __name__ == "__main__":
    sys.exit(main())
