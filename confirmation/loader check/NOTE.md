# loader check - what this folder is and what it is worth

A re-run of one already-banked evaluation under a different model loader, to test whether
the banked number was an artefact of that loader. It is a robustness check on one number.
Nothing here replaces a banked result.

## Why it was run

On 1 Aug 2026 the gemma-3-12b-it english base eval loaded through plain transformers
instead of unsloth. The eval harness wraps the unsloth load in a try/except and falls back
silently, printing the reason only to cell output, and that session's output was lost. The
cause is unknown and unrecoverable. Every other run in the study loaded through unsloth, so
one number sat on the board with a stack that did not match the rest.

## What was run

ONEOFF_gemma3_12b_en_unsloth_recheck.ipynb (oneoff-v1), 3 Aug 2026, on an L4 at 4-bit NF4.
Same benchmark (v2/benchmarks/english/test, 2057 items), same p1 prompt, same seed 3407,
same greedy 256-token decode, same pinned stack (torch 2.10.0, transformers 5.5.0, unsloth
2026.7.2). The loader tripwire was a hard stop: anything other than unsloth would have
aborted before generating a single item. All outputs land here, outside the four condition
folders, so the self-healing results CSV cannot pick this run up and nothing banked was
touched.

## What it found

    unsloth (this run)      0.7404   1523/2057   valid 0.9820
    banked (transformers)   0.7453   1533/2057   valid 0.9815

Ten items apart. Discordant pairs 21 and 31. Exact two-sided McNemar p = 0.21161, not
significant at 0.05. Chat template sha identical on both sides (7de1c58e208eda46) and
prompt sha asserted equal, so the two runs rendered exactly the same text to the model.
The loaders differed only in the quantisation and kernel path.

## What was decided

The decision rule was fixed before the run, written into the notebook: a non-significant
delta closes the question and the banked number stands; a significant one would have meant
flagging the banked english figure before any gemma adapter comparison used it as baseline.
The delta is not significant, so 0.7453 remains the run of record and every comparison
against it proceeds unchanged.

## What this does NOT establish

Keep the claim narrow. This run is worth exactly one sentence in the write-up.

- It covers one model, one condition, one pair of runs. It is not evidence that the two
  loaders are interchangeable in general, on other models, or at other precisions.
- Not significant means no detectable difference, not proof of no difference. With 52
  discordant pairs the test would fail to detect a small real effect.
- It does not explain why the fallback happened on 1 Aug. That cause remains unknown.
- It validates no other run on the board.
- It is not what prevents a repeat. That is the run-v9 loader tripwire, which refuses to
  generate or score any eval that did not load through unsloth. This run only checked the
  one number that had already slipped through.

## Cost

About 3 hours on an L4, roughly 15 compute units.

## One sentence for the write-up

The single evaluation that loaded through a fallback path was re-run on the standard loader
and agreed with the banked result (0.7404 vs 0.7453, exact McNemar p = 0.21), so the banked
figure was retained.
