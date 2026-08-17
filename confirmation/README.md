# Two checks on the results

Neither is one of the 57 scores. They are the evidence behind two sentences in the dissertation (sections 3.7 and 3.10). Both folders keep the note written at the time, in the project's own shorthand.

archived ministral base runs/ is the four scores the two Ministral models got out of the box before the evaluation was fixed to send only the study prompt (their own chat template had been putting the vendor's default system prompt in front of it). The four were redone with the fix, and the redone scores are the ones in results/. These are kept because comparing them with the redone ones measures what that extra prompt cost, 0.29 to 1.60 points. Same per-question files as every other run.

loader check/ is one score checked twice. The Gemma 3 12B English out-of-the-box run in results/ had loaded through a different software path from every other run (plain transformers instead of Unsloth, after a silent fallback). It was rerun on the standard path: 0.7404 against the banked 0.7453, ten questions apart, not a significant difference, so the banked score was kept. loader_check_report.txt is the comparison, NOTE.md says what it does and does not show, and english/ holds the rerun's per-question files.
