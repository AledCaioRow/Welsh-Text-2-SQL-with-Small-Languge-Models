# How the Welsh training data was made

spider_train_cy_colab.ipynb is the Colab notebook that translated Spider's training split into Welsh in one pass on 14 July 2026. It needs a GPU (a T4 is enough) and the NLLB-200 model, facebook/nllb-200-distilled-1.3B, which is 5.5 GB and public on Hugging Face, so it is not in this folder.

What it does, in order: translates every table and column name once into a word list (the lexicon); renames the schemas and the SQLite databases with that list and rewrites the gold SQL to match; translates each question; then runs every gold query on the English and the Welsh copy of its database and keeps only the rows where the answers agree. Names, SQL and database cells share one vocabulary, so a term is rendered the same way wherever it appears. The translation model only ever saw names and questions, never SQL.

db_id_cy.json is the list of Welsh database names the notebook uses (soccer_1 becomes pel_droed_1, and so on).

pipeline output/ is what the run wrote: REPORT.md (the six gates, two failed), MANIFEST.json (counts, settings, a sha256 per output file), lexicon.csv (the English to Welsh term list), values.csv (every stored value it decided on, 391 translated and 674 kept in English, each with the reason), mt_spotcheck.csv (60 random rows, English and Welsh side by side) and tables_cy.json (the Welsh schemas).

The 140 Welsh-renamed training databases (about 370 MB) and the smaller training sets of 1,000, 2,000 and 4,000 rows the notebook also writes are not here; the two full-size training files are one level up.
