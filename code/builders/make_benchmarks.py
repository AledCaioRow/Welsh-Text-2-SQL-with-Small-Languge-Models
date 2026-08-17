#!/usr/bin/env python3
"""
make_benchmarks.py - builds benchmarks/ deterministically. builds the four 2057-row test sets.

    python make_benchmarks.py                       english + welsh only (default)
    python make_benchmarks.py --all                 all four, after the translation is assembled
    python make_benchmarks.py --welsh-src <dir>     welsh source bundle (default: translation/assembled/test
                                                    if it exists, else benchmarks v1/welsh/test)

Inputs stay 2147-row aligned. This script filters aan_1 (90 questions) at the end, so
indices inside the inputs never move. wenglish = welsh question + english everything else.
engwelsh = english question + welsh everything else. Output: benchmarks/<cond>/test.
"""
import argparse, datetime, json, os, shutil, sys

HERE = os.path.dirname(os.path.abspath(__file__))
ARCH = os.path.join(HERE, "benchmarks v1")
ASSEMBLED = os.path.join(HERE, "translation", "assembled", "test")


def load(bundle):
    with open(os.path.join(bundle, "test.json"), encoding="utf-8") as f:
        rows = json.load(f)
    with open(os.path.join(bundle, "test_tables.json"), encoding="utf-8") as f:
        tables = json.load(f)
    return rows, tables


def write_bundle(out, rows, tables, db_src, note):
    if os.path.exists(out):
        shutil.rmtree(out)
    os.makedirs(out)
    with open(os.path.join(out, "test.json"), "w", encoding="utf-8") as f:
        json.dump(rows, f, ensure_ascii=False, indent=2)
    with open(os.path.join(out, "test_gold.sql"), "w", encoding="utf-8") as f:
        f.write("\n".join(r["query"] + "\t" + r["db_id"] for r in rows) + "\n")
    with open(os.path.join(out, "test_tables.json"), "w", encoding="utf-8") as f:
        json.dump([t for t in tables if t["db_id"] != "aan_1"], f, ensure_ascii=False, indent=2)
    dbs = sorted({r["db_id"] for r in rows})
    dst_dbdir = os.path.join(out, "test_database")
    os.makedirs(dst_dbdir)
    for db in dbs:
        shutil.copytree(os.path.join(db_src, db), os.path.join(dst_dbdir, db))
    with open(os.path.join(out, "README.txt"), "w", encoding="utf-8") as f:
        f.write(note + "\n" + f"built {datetime.datetime.now().isoformat(timespec='seconds')}"
                + f"\nquestions {len(rows)}, databases {len(dbs)}\n")
    print(f"  {os.path.basename(os.path.dirname(out)):10s} {len(rows)} questions, {len(dbs)} dbs")


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--welsh-src", default=ASSEMBLED if os.path.exists(ASSEMBLED)
                    else os.path.join(ARCH, "welsh", "test"))
    ap.add_argument("--english-src", default=os.path.join(ARCH, "english", "test"))
    ap.add_argument("--all", action="store_true", help="also build wenglish + engwelsh")
    ap.add_argument("--out", default=os.path.join(HERE, "benchmarks"))
    args = ap.parse_args()

    print("welsh source  :", args.welsh_src)
    print("english source:", args.english_src)
    en_rows, en_tables = load(args.english_src)
    cy_rows, cy_tables = load(args.welsh_src)
    if len(en_rows) != len(cy_rows):
        # a welsh source assembled with --drop-aan is already aan_1-free. drop the
        # english aan_1 rows to line up. anything else is a real break.
        en_no_aan = [r for r in en_rows if r["db_id"] != "aan_1"]
        if len(en_no_aan) == len(cy_rows):
            en_rows = en_no_aan
        else:
            sys.exit(f"alignment broken: {len(en_rows)} english vs {len(cy_rows)} welsh rows")

    keep = [i for i in range(len(en_rows))
            if en_rows[i]["db_id"] != "aan_1" and cy_rows[i]["db_id"] != "aan_1"]
    en_db = os.path.join(args.english_src, "test_database")
    cy_db = os.path.join(args.welsh_src, "test_database")
    stamp = "source: " + args.welsh_src

    write_bundle(os.path.join(args.out, "english", "test"),
                 [en_rows[i] for i in keep], en_tables, en_db,
                 "english questions + english sql + english dbs")
    write_bundle(os.path.join(args.out, "welsh", "test"),
                 [cy_rows[i] for i in keep], cy_tables, cy_db,
                 "welsh questions + welsh sql + welsh dbs. " + stamp)
    for extra in ("db_id_map_cy_en.csv",):
        p = os.path.join(args.welsh_src, extra)
        if os.path.exists(p):
            shutil.copyfile(p, os.path.join(args.out, "welsh", "test", extra))

    if args.all:
        weng = []
        for i in keep:
            r = dict(en_rows[i])
            r["question"] = cy_rows[i]["question"]
            r["question_toks"] = cy_rows[i].get("question_toks", [])
            weng.append(r)
        write_bundle(os.path.join(args.out, "wenglish", "test"), weng, en_tables, en_db,
                     "welsh questions verbatim + english sql + english dbs. " + stamp)
        engw = []
        for i in keep:
            r = dict(cy_rows[i])
            r["question"] = en_rows[i]["question"]
            r["question_toks"] = en_rows[i].get("question_toks", [])
            engw.append(r)
        write_bundle(os.path.join(args.out, "engwelsh", "test"), engw, cy_tables, cy_db,
                     "english questions + welsh sql + welsh dbs. " + stamp)
    else:
        print("  wenglish + engwelsh skipped (use --all once the translation is assembled)")
    print("done. benchmarks are not comparable to anything measured on other versions.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
