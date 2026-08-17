# The benchmarks

english/test is Spider's test split as released (Yu et al., 2018), minus one database (aan_1, long free-text passages) that was dropped whole. 2,057 questions over 39 databases. It is here so nobody has to redo that cut.

welsh/test is the same 2,057 questions translated into Welsh, with the table and column names, the gold SQL (the correct query for each question) and the values stored inside the databases translated too. Row i of one test.json is the same question as row i of the other. welsh/test/db_id_map_cy_en.csv pairs the Welsh database names with the English ones.

Both have Spider's own layout: test.json (one object per question with db_id, question and the gold query), test_gold.sql (the gold queries, one per line), test_tables.json (every schema) and `test_database/<db>/<db>.sqlite` (the databases). Every gold query was run on both copies and the rows compared before either was used; both were built on 30 July 2026.

The BIRD scores in results/bird were made on the 500 questions of BIRD Mini-Dev (Li et al., 2023), downloaded from the link below, with BIRD's per-question evidence hint left out (code/builders/build_bird_bundle.py does the cut), so they are not comparable with published BIRD figures. BIRD is not copied here.

archived cross conditions/ holds two more test sets that were built and verified but never scored: wenglish (Welsh questions over the English databases) and engwelsh (English questions over the Welsh databases). Kept as an archive; nothing in the dissertation rests on them.

Downloads:

Spider: https://drive.google.com/file/d/1403EGqzIDoHMdQF4c9Bkyl7dZLZ5Wt6J/view?usp=sharing (from https://yale-lily.github.io/spider)

BIRD Mini-Dev: https://bird-bench.oss-cn-beijing.aliyuncs.com/minidev.zip (from https://github.com/bird-bench/mini_dev)
