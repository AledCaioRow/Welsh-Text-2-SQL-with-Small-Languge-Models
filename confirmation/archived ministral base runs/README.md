# Archived: the four ministral base evals that carried a vendor system prompt

Moved here 2026-08-03, nothing deleted. These are valid runs of a different prompt, kept as
evidence and as the before side of the correction. They are outside the four condition
folders, so the self-healing results CSV cannot pick them up.

    unsloth_Ministral-3-8B-Instruct-2512_welsh_4bit      0.5207
    unsloth_Ministral-3-8B-Instruct-2512_english_4bit    0.6247
    unsloth_Ministral-3-3B-Instruct-2512_welsh_4bit      0.3238
    unsloth_Ministral-3-3B-Instruct-2512_english_4bit    0.5061

Each keeps its full set: summary.json, items.jsonl, generations.jsonl, preds .sql. All four
are re-scorable without a GPU, exactly as before.

## Why they were pulled

The eval harness renders the prompt with `tokenizer.apply_chat_template`. Ministral-3's own
chat template injects a vendor system prompt before p1: 2,406 characters, 535 tokens, naming
the model and Mistral AI, with a knowledge cutoff, a date, tool-calling instructions, an
instruction to answer in the user's language, and this line:

    If the user's question is not clear, ambiguous, or does not provide enough context for
    you to accurately answer the question, you do not try to answer it right away and you
    rather ask the user to clarify their request

A schema and a bare question is exactly the kind of input that reads as under-specified, so
the model was under instruction to ask a question rather than write SQL.

LLaMA-Factory's training render injects none of it. That mismatch is why the label canary
refused all four ministral trains on 2026-08-02, and it is why these evals scored a prompt
the study never intended.

Gemma 3 and Qwen 3.5 inject nothing: 9 and 10 tokens of turn markers. An audit of all 33
sweep arms on 2026-08-03 put ministral top of the board for injected prompt size, more than
seven times the next worst in tokens. Four of the six locked grid models are unaffected.

## What replaces them

Template normalisation, added to the builder 2026-08-03. Every grid model is prompted with
p1 inside its own turn markers and nothing else, with LLaMA-Factory's template as the
reference on both the training and the evaluation side, so the two are identical by
construction. It is a no-op wherever they already agree, which is every gemma and qwen
model, and it raises rather than proceeding if normalisation does not converge.

The replacement runs will appear in v2/results/welsh and v2/results/english under the same
four run names. Compare against the numbers above to see what the vendor system prompt cost.

## Not corrected here

The July baseline sweep used the same rendering path, so ministral's two sweep arms
(ministral3_8b .5228, ministral3_3b .3195) also carried the system prompt. The screen ranked
models as officially prompted, one uniform rule across all 33 arms, and the top of that board
is all clean: gemma3_12b .6349, qwen35_9b .5975, glm4_9b .5270 carry 9, 10 and 5 tokens
respectively. Ministral was handicapped and still cleared the fallback llama pair
(llama31_8b .4979, llama32_3b .2614), so the grid decision holds. A clean re-screen of the
two ministral arms is optional and cheap, about 250 items each.
