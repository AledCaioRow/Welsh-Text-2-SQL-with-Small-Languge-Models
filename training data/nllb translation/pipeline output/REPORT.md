# Spider train -> Welsh: run report (2026-07-14T19:57:30.887539+00:00)
- Rows: 7000 in, 6948 out | drops 43 (rate 0.0062) | source-broken 3
- Execution gate: {'ok': 6991, 'result_mismatch': 2, 'source_broken': 3, 'excluded_ambiguous_tiebreak': 4}
- Audit: {"rows": 6948, "literal_preservation": 0.9876, "rows_with_literals": 1936, "number_preservation": 1.0, "rows_with_numbers": 1067, "value_tri_consistency": 0.9806, "translated_value_mentions": 981, "value_decisions": {"kept_loanword_or_name": 369, "kept_like_pattern": 92, "kept_like_scanned_column": 94, "translate": 391, "kept_code": 106, "kept_long_title": 6, "kept_collision": 2, "kept_mt_failed": 1, "kept_nonalpha": 4}, "lexicon_alignment": 0.8193, "alignment_mentions": 14486, "cap_hits": 0}
- Gates: {"G1_complete_rows": true, "G2_execution_equivalence_value_mapped": true, "G3_drop_rate": true, "G4_value_number_preservation": false, "G5_finetune_files": true, "G6_value_tri_consistency": false}
- Doses: {"1k": 1000, "2k": 2000, "4k": 4000, "6948": 6948}
- Value decisions: {"kept_loanword_or_name": 369, "kept_like_pattern": 92, "kept_like_scanned_column": 94, "translate": 391, "kept_code": 106, "kept_long_title": 6, "kept_collision": 2, "kept_mt_failed": 1, "kept_nonalpha": 4}
- Model: facebook/nllb-200-distilled-1.3B @ main (direct curl download)
- Next: review mt_spotcheck.csv (60 rows) and values.csv (every kept-English value + why);
  fix terms via lexicon_overrides.csv / values via value_overrides.csv, then Run All again.
