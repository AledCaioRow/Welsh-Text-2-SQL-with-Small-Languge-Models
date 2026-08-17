# Two test sets that were built but never scored

wenglish/test: the Welsh questions asked over the English databases, English gold SQL.
engwelsh/test: the English questions asked over the Welsh databases, Welsh gold SQL.

Same 2,057 questions, same 39 databases, same layout as ../english/test and ../welsh/test, verified the same way on 30 July 2026. Scoring the six models on these two would split the Welsh penalty between the language of the question and the language of the database. That was planned and dropped when the compute ran out; nothing in the dissertation uses them.

crosslingual_exclude.json lists 72 question positions (zero-based, into test.json) to drop before scoring either of these two: 65 where the gold query quotes a stored value that is translated in one language and not the other, and 7 where the English and Welsh gold answers differ on purpose.
