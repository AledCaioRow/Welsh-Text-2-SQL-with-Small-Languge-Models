# The training data

spider_en_6948.jsonl is Spider's training split in English, 6,948 rows. spider_cy_6948.jsonl is the same 6,948 rows machine translated into Welsh: Welsh table and column names, Welsh SQL, Welsh questions. Row i of one file is row i of the other. Each row has example_id, row_id, db_id, db_id_cy, lang, hardness, question, schema_ddl (the CREATE TABLE statements the model saw) and query (the gold SQL). train_cy.json is the master file both were cut from, with English and Welsh side by side.

Every adapter in models/ was trained on one of the two jsonl files, whole. The sha256 of each file is in nllb translation/pipeline output/MANIFEST.json under finetune_sets 6948, and matches.

The Welsh side is machine translation from NLLB-200 (facebook/nllb-200-distilled-1.3B), made by the notebook in nllb translation/. 7,000 rows went in and 6,948 came out; rows were dropped where the translated query did not return the same rows as the English one, where Spider's own gold SQL is broken (3 rows), where a renamed value made a tie-break query ambiguous, or where the translation itself failed a check (43 rows). Two of the pipeline's six quality gates failed (value and number preservation, and value consistency across question, SQL and database), which the dissertation reports as a limit of the training data. The gate report is nllb translation/pipeline output/REPORT.md.

Spider's train and test databases do not overlap, so nothing here appears in benchmark/.
