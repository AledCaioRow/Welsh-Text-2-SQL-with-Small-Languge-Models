# build_run_notebooks.py - the v2 run-notebook builder (runv2-v2, 2026-08-04)
# ==============================================================================================
# Built to "v2/SPEC test train colabs.md" and "v2/SPEC run-v9 rebuild.md". Emits,
# deterministically, into "v2/notebooks run-v11/" (a NEW folder per runner version: fresh
# Drive file ids, so a stale Colab tab holding an older copy can never autosave over these
# files - the 2026-08-03 clobber that regressed RUN_gemma3/RUN_qwen35 to run-v7 on Drive; the
# pre-v9 generation is archived in "v2/notebooks archive 2026-08-03/"):
#
#   notebooks run-v11/SMOKE_test_train.ipynb  one-click L4 smoke test over all six grid models
#   notebooks run-v11/RUN_gemma3.ipynb        family runner: gemma3_12b then gemma3_4b
#   notebooks run-v11/RUN_qwen35.ipynb        family runner: qwen35_9b then qwen35_4b
#   notebooks run-v11/RUN_ministral3.ipynb    family runner: ministral3_8b then ministral3_3b
#   notebooks run-v11/ONEOFF_gemma3_12b_en_unsloth_recheck.ipynb
#                                 one job: rerun the gemma-3-12b english BASE eval on the
#                                 unsloth loader and McNemar it against the banked run that
#                                 silently fell back to plain transformers (2026-08-01)
#   v2/github/test.ipynb          public: any model or adapter on any benchmark  (UNCHANGED)
#   v2/github/train.ipynb         public: any model on any condition, frozen recipe (UNCHANGED)
#   v2/github/README.md           public: one page                               (UNCHANGED)
#   v2/lf_configs/<key>_<cond>.yaml   the 24 grid configs, byte-frozen since runv2-v1
#                                     (stamped YAML_STAMP, never rewritten by version bumps)
#
# It also patches the install cells of v2/eval/LF_eval_colab.ipynb and
# v2/train/LF_train_colab.ipynb with the sweep's v5.4 torchaudio/torchvision re-pin
# (idempotent: a second run changes nothing).
#
# SCIENCE CELLS ARE NOT WRITTEN HERE. They are extracted verbatim, at build time, from
#   v2/eval/LF_eval_colab.ipynb   (primitives, bundles, load/generate, scorer, CSV rebuild,
#                                  resolve_model naming)
#   v2/train/LF_train_colab.ipynb (label canary, repo resolve, data conversion, train cell,
#                                  provenance)
#   v2/baseline sweep/LF_baseline_sweep.ipynb (heartbeat, free_arm cleanup, v5.4 install fix)
# so the smoke test, the runners and the public pair cannot drift from the frozen notebooks.
# Every extraction is marker-anchored and asserts it found exactly what it expected: if a
# source notebook changes shape, this builder fails loudly instead of emitting drift.
#
# A second run must be byte-identical: the builder prints a sha256 diff per file to prove it.
# Regenerate after any edit here:  python build_run_notebooks.py   (run from v2/)
# Never hand-edit the generated notebooks or YAMLs.

import hashlib
import json
import pprint
import re
from pathlib import Path

BUILDER_VERSION = "runv2-v2"
# ----------------------------------------------------------------------------------------------
# CHANGE LOG. This is the primary record of why each version moved, so a reviewer asking
# "what changed between the build that trained this adapter and the build that scored it"
# can answer it from here. Rules: newest at the bottom, one entry per bump, never re-flow an
# old entry, always give the reason and not just the change. Re-ordered into v1 to v11 on
# 2026-08-04; before that the block read v7, v8, v2, v3, v4, v5, v6, v9 with v2 and v3
# stranded off the end of the v8 line where nobody would find them.
# ----------------------------------------------------------------------------------------------
RUNNER_VERSION = "run-v12"
# v1  initial build. No entry was written at the time and none is reconstructable now.
#     Treat as the baseline rather than as a missing reason.
# v2  per-model AMP flag. Undated in the original block; from the smoke log it lands with
#     smoke-v4, so late July or 2026-08-01.
# v3  uniform bf16 for the whole grid. The reason is not in this block and survives only in
#     the smoke log: Aled's consistency call, 4-bit NF4 loading untouched everywhere.
# v4  QUIT_RUNTIME_WHEN_DONE + block report file written to Drive.
# v5  train logs copied to Drive + the real error text in the fail status. v4's quit-on-done
#     destroyed the /content logs before anyone could read why all four gemma trains rc=1'd.
#     train_fail now counts as a bad step in the report verdict.
# v6  micro-batch 1x8. The gemma3 262k-vocab loss OOMs the L4 at 2x4. Effective batch,
#     schedule and step count unchanged.
# v7  evals refuse to run on non-L4 GPUs. A100 sessions train only and defer evals to the
#     next L4 session. Aled's eval policy made mechanical, 2026-08-02.
# v8  eos-aware canary override. ministral3's end-of-turn is the eos token, not a string
#     slot, and the frozen canary wrongly refused all four ministral trains. Caught live
#     2026-08-02.
# v9  generated set moves to v2/notebooks run-v9/. Fresh Drive file ids kill the stale-tab
#     autosave clobber, 2026-08-03. Plus the eval-side loader tripwire: a load that is not
#     on the unsloth stack defers the step (loader_fallback) instead of silently scoring
#     off-stack, the way the banked gemma-3-12b english base eval ended up loader:
#     transformers (2026-08-01).
# v10 template normalisation cell (p1 and nothing else). Cut by hand into one ministral
#     runner on 2026-08-04 and never given a builder version, so the next rebuild would
#     have dropped it. Folded back into the builder here so the whole set carries it.
# v11 torchao shim in the install cell, 2026-08-04. peft's dispatch_torchao imports
#     LinearActivationQuantizedTensor unconditionally and torchao 0.18.0 dropped the symbol,
#     which killed both Ministral-3-8B trains. Proven by SMOKE_ministral_train (23/23 green)
#     before landing here.
# v12 template normalisation matches the grid case-insensitively, 2026-08-04. An adapter job
#     reads base_model from the adapter config, which is lower-cased for the ministral pair,
#     and both tests in the lookup were case-sensitive, so the cell silently took its LEFT
#     UNCHANGED branch and the adapter kept the vendor chat template it had saved. Found by
#     an audit of chat_template_sha256 across the banked runs: both Ministral-3-3B adapter
#     evals record a81fa42ad89f88c7, the persona-bearing template, where the clean Ministral
#     base evals record 071972ab832d3358 and every other adapter in the grid records its own
#     family's clean hash. The LEFT UNCHANGED message is now loud, because silence is what
#     let this through.

SMOKE_VERSION = "smoke-v8"
# v1  initial build, no entry written at the time.
# v2  lf shim in the install cell (the full-path target_modules fix).
# v3  qwen35 template qwen3_5, canary-decided, 2026-08-01.
# v4  per-model AMP flag after smoke run 3. gemma3 dies in the fp16 GradScaler; qwen35_9b
#     trained clean on fp16, loss 0.63.
# v5  uniform bf16 for all six. Aled's call, for consistency. 4-bit NF4 loading untouched
#     everywhere, recipe otherwise identical.
# v6  UNRECOVERABLE. No reason was logged when it bumped and nothing in the repo records
#     what moved: not PROVENANCE.md, not provenance_ledger.csv, not the archive READMEs,
#     not HANDOFF.md. Searched 2026-08-04. This is a known gap, not an empty bump.
# v7  UNRECOVERABLE, same search and same result. The stamp appears on the 2 Aug generation
#     (archive README, ledger row, PROVENANCE hash table) but no reason anywhere.
# v8  loader asserts: a base load must report 'unsloth' and an adapter reload
#     'unsloth(train-stack)', and a fallback is a FAIL, not a note. Plus a per-model
#     green/red verdict table and a render-mismatch first-divergence print. The 2026-08-02
#     ministral canary_fail printed matching 400-char tails; the actual divergence sat
#     earlier in the string and was invisible in the saved output.
ONEOFF_VERSION = "oneoff-v1"   # gemma-3-12b english base eval on the unsloth loader + exact
                               # McNemar vs the banked transformers-fallback run
GH_VERSION = "gh-v2"   # v2: eos-aware canary override cell in train.ipynb
EVAL_VERSION = "eval-v3.2"           # harness lineage stamped into eval summaries
TRAIN_NB_VERSION = "train-v3-lf3"    # startswith('train-v3') so eval 'pending' discovers runs
LF_COMMIT = "ef2d8f9da66ef13378dc8068dabc99cfe89a9736"
UNSLOTH_PIN = "2026.7.2"
TRANSFORMERS_PIN = "5.5.0"           # eval pin; run 1 provenance shows LF resolved the same
DRIVE_REPO = "/content/drive/MyDrive/Syn-SQL Spider train  BIRD train"  # TWO spaces before BIRD
V2_DIR_NAME = "v2"
DRIVE_V2 = DRIVE_REPO + "/" + V2_DIR_NAME
MODELS_DIR_NAME = "fine tune models"

# The 24 grid YAMLs on disk carry this stamp and are byte-frozen: a builder version bump
# must never rewrite a frozen config (they must print "unchanged" on every rebuild).
YAML_STAMP = "runv2-v1"

VERSION_DIR = Path(__file__).resolve().parent    # .../v2
REPO = VERSION_DIR.parent
CONFIG_DIR = VERSION_DIR / "lf_configs"
GITHUB_DIR = VERSION_DIR / "github"
# Generated notebooks land in a folder NAMED for the runner version: regenerating at a new
# version mints fresh Drive file ids, which is the structural fix for the autosave clobber
# (an open Colab tab tracks its file id and re-saves its stale copy over Drive-side edits;
# it can never follow the set into a new folder). Old sets are archived, never deleted.
NOTEBOOKS_DIR = VERSION_DIR / f"notebooks {RUNNER_VERSION}"

EVAL_NB = VERSION_DIR / "eval" / "LF_eval_colab.ipynb"
TRAIN_NB = VERSION_DIR / "train" / "LF_train_colab.ipynb"
SWEEP_NB = VERSION_DIR / "baseline sweep" / "LF_baseline_sweep.ipynb"
# LF_GO_NOGO_colab.ipynb is deliberately NOT touched by this builder (Aled, 2026-08-01:
# reverted). The smoke test is the gate: its per-model label canary runs the same checks.

INSTRUCTION = ("You are a text-to-SQL system. Given a database schema and a question, "
               "write one valid SQLite query that answers the question. "
               "Output only the SQL query, with no explanation and no markdown.")
INSTRUCTION_SHA16 = "c7e8631a429b9e8e"
assert hashlib.sha256(INSTRUCTION.encode("utf-8")).hexdigest()[:16] == INSTRUCTION_SHA16, \
    "INSTRUCTION drifted from the locked p1 text - do not build."

CONDITIONS = {"english": "en", "welsh": "cy", "wenglish": "wen", "engwelsh": "engw"}

# The locked grid (v2/baseline sweep/FUNNEL.md, 2026-07-31). Screen cy scores fix the order
# inside each family: large first, so a night that dies early still banked the best models.
# Repo ids and fallbacks are copied from the sweep arm table (never guessed). LF template
# names verified against the pinned commit source: qwen3_5 / qwen3_5_nothink and
# ministral3 / ministral are all registered at ef2d8f9.
# batch_start: sweep precedent (7B+ arms start at batch 4; OOM back-off halves from there).
MODELS = {
    # train_amp: bf16 for ALL SIX models (Aled, 2026-08-01: maximum consistency across the
    # grid; 4-bit NF4 loading is untouched and uniform everywhere). Background: smoke run 3
    # showed gemma3 dies in the fp16 GradScaler ("expected scalar type Float but found
    # Half") while qwen35_9b trained clean on fp16 (loss 0.63); bf16 on the L4 avoids the
    # scaler entirely, so one uniform flag covers the whole grid.
    "gemma3_12b": dict(
        model_id="unsloth/gemma-3-12b-it", fallback_id="google/gemma-3-12b-it",
        display="gemma-3-12b-it", template="gemma3", alt_template="gemma",
        quant4=True, params_b=12.2, batch_start=4, gpu="L4 (4-bit)", screen_cy=0.635,
        train_amp="bf16"),
    "gemma3_4b": dict(
        model_id="unsloth/gemma-3-4b-it", fallback_id="google/gemma-3-4b-it",
        display="gemma-3-4b-it", template="gemma3", alt_template="gemma",
        quant4=True, params_b=4.3, batch_start=8, gpu="L4 (4-bit)", screen_cy=0.369,
        train_amp="bf16"),
    # qwen35 template: qwen3_5, decided BY THE CANARY (smoke 2026-08-01: qwen3_5_nothink
    # failed the train/eval render match; qwen3_5 + enable_thinking false routes the empty
    # think block to the masked prompt side, matching the HF eval render, and matches the
    # lf2-era record for Qwen3.5).
    "qwen35_9b": dict(
        model_id="unsloth/Qwen3.5-9B", fallback_id="Qwen/Qwen3.5-9B",
        display="Qwen3.5-9B", template="qwen3_5", alt_template="qwen3_5_nothink",
        quant4=True, params_b=9.0, batch_start=4, gpu="L4 (4-bit)", screen_cy=0.598,
        train_amp="bf16"),
    "qwen35_4b": dict(
        model_id="unsloth/Qwen3.5-4B", fallback_id="Qwen/Qwen3.5-4B",
        display="Qwen3.5-4B", template="qwen3_5", alt_template="qwen3_5_nothink",
        quant4=True, params_b=4.7, batch_start=8, gpu="L4 (4-bit)", screen_cy=0.515,
        train_amp="bf16"),
    "ministral3_8b": dict(
        model_id="unsloth/Ministral-3-8B-Instruct-2512",
        fallback_id="mistralai/Ministral-3-8B-Instruct-2512",
        display="Ministral-3-8B-Instruct-2512", template="ministral3", alt_template="ministral",
        quant4=True, params_b=8.9, batch_start=4, gpu="L4 (4-bit)", screen_cy=0.523,
        train_amp="bf16"),
    "ministral3_3b": dict(
        model_id="unsloth/Ministral-3-3B-Instruct-2512",
        fallback_id="mistralai/Ministral-3-3B-Instruct-2512",
        display="Ministral-3-3B-Instruct-2512", template="ministral3", alt_template="ministral",
        quant4=True, params_b=3.8, batch_start=8, gpu="L4 (4-bit)", screen_cy=0.320,
        train_amp="bf16"),
}

FAMILIES = {
    "gemma3": ["gemma3_12b", "gemma3_4b"],
    "qwen35": ["qwen35_9b", "qwen35_4b"],
    "ministral3": ["ministral3_8b", "ministral3_3b"],
}
SMOKE_ORDER = FAMILIES["gemma3"] + FAMILIES["qwen35"] + FAMILIES["ministral3"]

FROZEN_TRAIN = {  # YAML key -> frozen value, identical to new/build_new_pipeline.py
    "use_unsloth": True,
    "trust_remote_code": True,
    "stage": "sft",
    "do_train": True,
    "finetuning_type": "lora",
    "lora_rank": 16,
    "lora_alpha": 16,
    "lora_dropout": 0.0,
    "lora_target": "all",
    "cutoff_len": 4096,
    "overwrite_cache": False,
    "preprocessing_num_workers": 6,
    "default_system": "",
    "enable_thinking": False,
    "logging_steps": 10,
    "save_steps": 50,
    "save_total_limit": 2,
    "overwrite_output_dir": False,
    "report_to": "none",
    # effective batch 8 as ever, chunked 1x8 instead of 2x4 (2026-08-01: gemma3's 262k
    # vocab OOMs the L4 at micro-batch 2 in the loss step, train_log evidence in the
    # gemma run folders; optimizer step count and schedule are identical either way)
    "per_device_train_batch_size": 1,
    "gradient_accumulation_steps": 8,
    "learning_rate": 2.0e-4,
    "num_train_epochs": 2.0,
    "lr_scheduler_type": "linear",
    "warmup_ratio": 0.03,
    "weight_decay": 0.01,
    "optim": "adamw_8bit",
    "seed": 3407,
    # the AMP flag (fp16 or bf16) is per model via MODELS[k]["train_amp"], not frozen here
}


# ----------------------------------------------------------------------------------------------
# YAML generation (precedent: new/build_new_pipeline.py build_yaml, output paths moved to v2)
# ----------------------------------------------------------------------------------------------

def yaml_scalar(v):
    if isinstance(v, bool):
        return "true" if v else "false"
    if isinstance(v, float) and v == 2.0e-4:
        return "2.0e-4"
    if isinstance(v, str):
        return "'" + v + "'" if (v == "" or ":" in v or v.startswith("{")) else v
    return str(v)


def build_yaml(mkey, cond):
    m = MODELS[mkey]
    run_name = f"{m['display']}_{cond}_full_lf"
    out_dir = f"{DRIVE_V2}/{MODELS_DIR_NAME}/{run_name}/adapter"
    lines = [
        f"# {mkey} x {cond} - generated by 'v2/build_run_notebooks.py' "
        f"({YAML_STAMP}); DO NOT hand-edit",
        f"# llamafactory pin: {LF_COMMIT}",
        f"# gpu note: {m['gpu']}",
        "",
        "### model",
        f"model_name_or_path: {m['model_id']}",
        f"# runtime fallback if the repo above is missing on the Hub: {m['fallback_id']}",
    ]
    if m["quant4"]:
        lines.append("quantization_bit: 4")
    else:
        lines.append("# quantization_bit omitted: 16-bit LoRA fallback")
    lines += [
        "use_unsloth: true",
        "trust_remote_code: true",
        "",
        "### method",
        "stage: sft",
        "do_train: true",
        "finetuning_type: lora",
        "lora_rank: 16",
        "lora_alpha: 16",
        "lora_dropout: 0.0",
        "lora_target: all",
        "",
        "### dataset",
        f"dataset: spider_{cond}",
        f"template: {m['template']}   # alt if canary mismatch: {m['alt_template']}",
        "cutoff_len: 4096",
        "overwrite_cache: false",
        "preprocessing_num_workers: 6",
        "default_system: ''",
        "enable_thinking: false",
        "",
        "### output",
        f"output_dir: {out_dir}",
        "logging_steps: 10",
        "save_steps: 50",
        "save_total_limit: 2",
        "overwrite_output_dir: false",
        "report_to: none",
        "",
        "### train",
        "per_device_train_batch_size: 1",
        "gradient_accumulation_steps: 8",
        "learning_rate: 2.0e-4",
        "num_train_epochs: 2.0",
        "lr_scheduler_type: linear",
        "warmup_ratio: 0.03",
        "weight_decay: 0.01",
        "optim: adamw_8bit",
        "seed: 3407",
        f"{m['train_amp']}: true",
        "",
    ]
    return "\n".join(lines)


# ----------------------------------------------------------------------------------------------
# Notebook assembly helpers (precedent: new/build_new_pipeline.py)
# ----------------------------------------------------------------------------------------------

def code(src):
    return {"cell_type": "code", "metadata": {}, "execution_count": None, "outputs": [],
            "source": src.splitlines(keepends=True)}


def md(src):
    return {"cell_type": "markdown", "metadata": {}, "source": src.splitlines(keepends=True)}


def notebook(cells):
    return {
        "nbformat": 4, "nbformat_minor": 5,
        "metadata": {
            "colab": {"provenance": []},
            "kernelspec": {"name": "python3", "display_name": "Python 3"},
            "language_info": {"name": "python"},
            "accelerator": "GPU",
        },
        "cells": cells,
    }


def subst(template_src, **kw):
    out = template_src
    for k, v in kw.items():
        out = out.replace("@@" + k + "@@", v)
    return out


# ----------------------------------------------------------------------------------------------
# Verbatim extraction from the frozen v2 notebooks
# ----------------------------------------------------------------------------------------------

def load_nb(path):
    return json.loads(Path(path).read_text(encoding="utf-8"))


def cell_text(cell):
    return "".join(cell["source"])


def find_cell(nb, marker, path):
    hits = [c for c in nb["cells"] if c["cell_type"] == "code" and marker in cell_text(c)]
    assert len(hits) == 1, f"{path}: expected exactly 1 cell containing {marker!r}, got {len(hits)}"
    return cell_text(hits[0])


def slice_between(text, start_marker, end_marker, what):
    i = text.find(start_marker)
    assert i >= 0, f"{what}: start marker not found: {start_marker!r}"
    if end_marker is None:
        return text[i:].rstrip("\n") + "\n"
    j = text.find(end_marker, i)
    assert j > i, f"{what}: end marker not found after start: {end_marker!r}"
    return text[i:j].rstrip("\n") + "\n"


def replace_once(text, old, new, what):
    n = text.count(old)
    assert n >= 1, f"{what}: expected to find {old!r}"
    return text.replace(old, new)


def replace_line(text, contains, new_line, what):
    lines = text.splitlines(keepends=True)
    hits = [i for i, l in enumerate(lines) if contains in l]
    assert len(hits) == 1, f"{what}: expected exactly 1 line containing {contains!r}, got {len(hits)}"
    eol = "\n" if lines[hits[0]].endswith("\n") else ""
    lines[hits[0]] = new_line + eol
    return "".join(lines)


EV = load_nb(EVAL_NB)
TR = load_nb(TRAIN_NB)
SW = load_nb(SWEEP_NB)

# eval notebook science cells, verbatim
E_PRIM = find_cell(EV, "SPIDER HARDNESS + EXECUTION PRIMITIVES", EVAL_NB)
E_MOUNT = find_cell(EV, "MOUNT DRIVE + PER-CONDITION TEST BUNDLES", EVAL_NB)
E_SETUP = find_cell(EV, "RUN SETUP (asks YOU at every run)", EVAL_NB)
E_GPU = find_cell(EV, "GPU CHECK + LOAD/GENERATE FUNCTIONS", EVAL_NB)
E_SCORE = find_cell(EV, "SCORING + RESULT FILES", EVAL_NB)
E_CSV = find_cell(EV, "SELF-HEALING SUMMARY CSVs", EVAL_NB)

# pure-function slices out of the input()-gated RUN SETUP cell (the input() parts stay behind)
EV_CLEAN = slice_between(E_SETUP, "def _clean(s):", "\n# --- precision", "eval _clean")
EV_RESOLVE = slice_between(E_SETUP, "# --- inspect a model id/path",
                           '# --- model(s): Enter = "pending"', "eval resolve_model block")

# train notebook science slices, verbatim (markers are dash-free unique substrings)
T_CELL3 = find_cell(TR, "convert the condition's 6948 file to alpaca format", TRAIN_NB)
T_CELL4 = find_cell(TR, "copy the frozen YAML from Drive", TRAIN_NB)
T_CELL5 = find_cell(TR, "the tripwire that caught (too late)", TRAIN_NB)
T_CELL6 = find_cell(TR, "auto-resumes from the last Drive checkpoint on rerun", TRAIN_NB)
T_CELL7 = find_cell(TR, "training_summary.json (schema-compatible with train-v3)", TRAIN_NB)
T_RESOLVE_REPO = slice_between(T_CELL4, "# Resolve the model repo:",
                               "\n# CONFIG ", "train resolve_repo")
T_CANARY_FUNCS = slice_between(T_CELL5, "import json, hashlib",
                               "# LABEL CANARY", "train canary functions")
T_CANARY_EXEC = slice_between(T_CELL5, "# LABEL CANARY", None, "train canary executable")

# sweep runtime guards, verbatim
S_GPUCELL = find_cell(SW, "DOWNLOAD HEARTBEAT (v5.3)", SWEEP_NB)
S_SWEEPCELL = find_cell(SW, "def free_arm(tag=''):", SWEEP_NB)
S_HEARTBEAT = slice_between(S_GPUCELL, "# ============================== DOWNLOAD HEARTBEAT",
                            "\ndef build_prompt", "sweep heartbeat")
S_FREE = slice_between(S_SWEEPCELL, "def purge_hf_cache():", "\nfor a in ARMS", "sweep free_arm")

# the exact McNemar out of the eval notebook's comparison cell, verbatim (the one-off's
# final cell runs it against the banked run; compare_runs itself stays behind because its
# path resolution lives inside RESULTS_ROOT/<cond> and cannot express the cross-folder pair)
E_COMPARE_CELL = find_cell(EV, "ALL RUNS SO FAR + PAIRED COMPARISON", EVAL_NB)
E_MCNEMAR = slice_between(E_COMPARE_CELL, "def mcnemar_exact",
                          "\ndef compare_runs", "eval mcnemar_exact")

# the loader tripwires key on the frozen loader's exact return strings; if load_model_for
# ever renames them, fail the BUILD rather than emit a wrapper that can never match
for _ls in ("loader = 'unsloth'", "loader = 'unsloth(train-stack)'",
            "loader = 'transformers(train-stack)' if job['adapter_dir'] else 'transformers'",
            "return model, tokenizer, tok, loader"):
    assert _ls in E_GPU, f"frozen load_model_for no longer contains {_ls!r} - update the tripwires"

# the github mount cell: same science, only the path plumbing is generic (reported deviation)
E_MOUNT_GH = E_MOUNT
E_MOUNT_GH = replace_once(
    E_MOUNT_GH,
    "from google.colab import drive\ndrive.mount('/content/drive')",
    "import os\nif 'COLAB_' in ''.join(os.environ.keys()):\n"
    "    from google.colab import drive\n    drive.mount('/content/drive')",
    "github mount guard")
E_MOUNT_GH = replace_line(
    E_MOUNT_GH, "Drive root not found",
    "assert ROOT.exists(), f'Data folder not found: {ROOT} - set ROOT_DIR in the config cell.'",
    "github root assert")
assert E_MOUNT_GH.count("ROOT / 'v2' / 'benchmarks'") == 3, \
    "eval _bundle no longer has the three v2 benchmark paths - update the github substitution"
E_MOUNT_GH = E_MOUNT_GH.replace("ROOT / 'v2' / 'benchmarks'", "ROOT / 'benchmarks'")

# sanity: the frozen text this builder depends on is still where it was
for _frag, _src in [
    ("def resolve_model(mid):", EV_RESOLVE),
    ("def run_name_for(info, eval_cond):", EV_RESOLVE),
    ("def canary_one(tokenizer, template, row, verbose=False):", T_CANARY_FUNCS),
    ("def train_eval_match(tokenizer, template, row):", T_CANARY_FUNCS),
    ("def resolve_repo(primary, fallback):", T_RESOLVE_REPO),
    ("class heartbeat:", S_HEARTBEAT),
    ("def free_arm(tag=''):", S_FREE),
    ("def generate_run(job, ctx, model, tokenizer, tok):", E_GPU),
    ("def score_run(job, ctx, done, loader, chat_template_sha=''):", E_SCORE),
    ("def rebuild_results_csvs():", E_CSV),
    ("def mcnemar_exact(correct_a, correct_b):", E_MCNEMAR),
]:
    assert _frag in _src, f"extraction lost an expected function: {_frag}"
assert "def compare_runs" not in E_MCNEMAR, \
    "mcnemar slice overran into compare_runs - check the eval comparison cell markers"


# ----------------------------------------------------------------------------------------------
# The v5.4 install fix (ported from the sweep, self-contained top-level form)
# ----------------------------------------------------------------------------------------------

V54_BLOCK = r'''# v5.4 (31 Jul 2026), ported from the baseline sweep: the Colab image ships a newer torch
# than the pins above resolve to. pip moves torch but leaves the image's preinstalled
# torchaudio + torchvision, built against the newer torch, and importing either dies with
# OSError "undefined symbol: torch_dtype_float4_e2m1fn_x2". Plain removal does not work
# either: transformers >= 5.10 hard-imports torchaudio the moment AutoProcessor resolves.
# So: whichever of the two no longer imports in a clean subprocess is re-pinned to the wheel
# built for the torch actually installed (torchaudio tracks torch major.minor, torchvision
# per the map). --no-deps so pip cannot move torch itself. NEVER plain-uninstall these.
import os as _v54_os
if 'COLAB_' in ''.join(_v54_os.environ.keys()):
    import subprocess as _v54_sp, sys as _v54_sys
    import importlib.metadata as _v54_md
    _tmm = '.'.join(_v54_md.version('torch').split('+')[0].split('.')[:2])
    _tv_map = {'2.5': '0.20', '2.6': '0.21', '2.7': '0.22', '2.8': '0.23', '2.9': '0.24', '2.10': '0.25'}
    for _pkg, _pin in (('torchaudio', _tmm), ('torchvision', _tv_map.get(_tmm))):
        if _v54_sp.run([_v54_sys.executable, '-c', 'import ' + _pkg], capture_output=True).returncode == 0:
            print(_pkg, 'imports clean')
            continue
        if _pin:
            !pip install --quiet --no-deps "{_pkg}=={_pin}.*"
        else:
            !pip uninstall --quiet -y {_pkg}
        if _v54_sp.run([_v54_sys.executable, '-c', 'import ' + _pkg], capture_output=True).returncode != 0:
            print('WARNING:', _pkg, 'still does not import; loads that need it will fail')
        else:
            print(_pkg, 're-pinned to match torch', _tmm)'''

assert "v5.4 (31 Jul 2026)" in find_cell(SW, "INSTALL (Colab)", SWEEP_NB), \
    "the sweep install cell no longer carries the v5.4 fix this port is based on"


# ----------------------------------------------------------------------------------------------
# The lf shim (2026-08-01): found live by the smoke test on gemma3_12b, mechanism verified in
# the pinned sources of both sides. LLaMA-Factory's patch_target_modules (visual.py) rewrites
# lora_target into FULL module paths for composite model types so the frozen vision tower is
# skipped, and gemma3, qwen3_5 and mistral3 (the Ministral-3 arch) are ALL registered
# composite types at this pin, so every grid model is affected. unsloth's get_peft_model only
# accepts short suffix names and dies with "No layers to finetune?" on full paths. unsloth
# does its own vision exclusion, so handing it the unique suffixes IS the intended recipe:
# LoRA on the language model's q,k,v,o,gate,up,down projections, vision tower frozen.
# ----------------------------------------------------------------------------------------------

LF_SHIM_BLOCK = r'''# lf shim (2026-08-01): LLaMA-Factory rewrites lora_target into FULL module paths for
# multimodal-architecture models (gemma3, qwen3_5 and mistral3 are all registered composite
# types at this pin) so the frozen vision tower is skipped, but unsloth's get_peft_model
# accepts only short suffix names and dies with "No layers to finetune?" on full paths
# (caught live by the smoke test on gemma3_12b). unsloth does its own vision exclusion, so
# handing it the unique suffixes is the intended recipe exactly: LoRA on the language
# model's q,k,v,o,gate,up,down projections, vision tower frozen. Verified against the
# pinned source of both sides. Idempotent; aborts loudly if the pinned file ever drifts.
_shim_path = '/content/LLaMA-Factory/src/llamafactory/model/model_utils/unsloth.py'
_shim_src = open(_shim_path, encoding='utf-8').read()
if 'lf shim: suffixes for unsloth' not in _shim_src:
    _shim_old = '    return FastLanguageModel.get_peft_model(**peft_kwargs, **unsloth_peft_kwargs)'
    assert _shim_src.count(_shim_old) == 1, (
        'unsloth.py does not look like the pinned version - has the LLaMA-Factory pin moved? '
        'NOT safe to train; regenerate the notebooks against the new pin first')
    _shim_new = (
        '    if "target_modules" in peft_kwargs:  # lf shim: suffixes for unsloth\n'
        '        peft_kwargs = dict(peft_kwargs)\n'
        '        peft_kwargs["target_modules"] = sorted({str(_n).split(".")[-1]\n'
        '                                                for _n in peft_kwargs["target_modules"]})\n'
        + _shim_old)
    with open(_shim_path, 'w', encoding='utf-8') as _f:
        _f.write(_shim_src.replace(_shim_old, _shim_new))
    print('lf shim applied: unsloth gets suffix target_modules, vision tower stays frozen')
else:
    print('lf shim already applied')'''


# ----------------------------------------------------------------------------------------------
# The torchao shim (2026-08-04): both Ministral-3-8B trains died at LoRA injection with
# ImportError on LinearActivationQuantizedTensor. peft walks a list of dispatchers to build
# each LoRA layer and dispatch_torchao imports two torchao tensor classes unconditionally, but
# torchao 0.18.0 no longer exports that name. The dispatcher is only a probe: it isinstance
# checks the weight and returns None for anything that is not one of its own tensor types, so
# guarding the import restores the exact stock behaviour. Five of the six grid models have
# every target layer as a bnb 4-bit Linear, which the bnb dispatcher claims first, so they
# never reach this line, which is why only the 8B fell over.
# The executable body below is byte-identical to the block proven by SMOKE_ministral_train
# (mini-smoke-v1, 23/23 green, 2026-08-04): dispatcher probe plus two real trains with
# adapter fingerprints matching the banked ones.
# ----------------------------------------------------------------------------------------------

TORCHAO_SHIM_BLOCK = r'''# torchao shim (2026-08-04): peft's dispatch_torchao does an unconditional
#     from torchao.quantization import LinearActivationQuantizedTensor
# and the torchao in this image no longer exports that name, so LoRA injection raises
# ImportError for any target layer that is not a bnb 4-bit Linear. That killed both
# Ministral-3-8B trains on 4 Aug 2026; the 3B never reached the dispatcher and trained fine.
#
# The dispatcher is a PROBE. It imports two torchao tensor classes, isinstance-checks the
# weight, and returns None when the weight is neither, which sends peft on to the next
# dispatcher and finally to the default LoRA layer. On bnb NF4 and bf16 weights the answer is
# always None. Guarding the import restores that exact behaviour and changes nothing else: the
# five models whose targets are all bnb 4-bit never reach this line at all.
#
# Written to the FILE ON DISK on purpose. llamafactory-cli trains in a subprocess, so a kernel
# monkeypatch would not reach the trainer. peft is located without importing it, because
# unsloth insists on being imported before peft in any process that will load a model.
# Idempotent, and it aborts loudly if the pinned source has moved.
import importlib.util, os

_spec = importlib.util.find_spec('peft')
assert _spec and _spec.origin, 'peft is not installed - the install cell above did not finish'
_tao_path = os.path.join(os.path.dirname(_spec.origin), 'tuners', 'lora', 'torchao.py')
assert os.path.isfile(_tao_path), 'peft dispatch_torchao is not where expected: ' + _tao_path

_tao_src = open(_tao_path, encoding='utf-8').read()
if 'torchao shim' not in _tao_src:
    _tao_old = '    from torchao.quantization import LinearActivationQuantizedTensor\n'
    assert _tao_src.count(_tao_old) == 1, (
        'peft/tuners/lora/torchao.py does not look like the pinned version: expected exactly '
        f'one plain import of LinearActivationQuantizedTensor, found {_tao_src.count(_tao_old)}. '
        'NOT safe to train - check the peft pin before going any further.')
    _tao_new = ('    try:  # torchao shim (2026-08-04)\n'
                '        from torchao.quantization import LinearActivationQuantizedTensor\n'
                '    except ImportError:  # this torchao build dropped the symbol; a bnb 4-bit\n'
                '        class LinearActivationQuantizedTensor:  # or bf16 weight is not an\n'
                '            pass                                # instance of it either way\n')
    with open(_tao_path, 'w', encoding='utf-8') as _f:
        _f.write(_tao_src.replace(_tao_old, _tao_new))
    print('torchao shim applied to', _tao_path)
else:
    print('torchao shim already applied to', _tao_path)

import importlib.metadata as _im
def _ver(p):
    try:
        return _im.version(p)
    except Exception:
        return 'absent'
print('peft', _ver('peft'), '| torchao', _ver('torchao'), '| bitsandbytes', _ver('bitsandbytes'))'''


def patch_install_cell(nb_path, marker):
    nb = load_nb(nb_path)
    hits = [c for c in nb["cells"] if c["cell_type"] == "code" and marker in cell_text(c)]
    assert len(hits) == 1, f"{nb_path}: expected 1 install cell containing {marker!r}"
    cell = hits[0]
    if "v5.4 (31 Jul 2026)" in cell_text(cell):
        return False
    new_src = cell_text(cell).rstrip("\n") + "\n\n" + V54_BLOCK + "\n"
    cell["source"] = new_src.splitlines(keepends=True)
    Path(nb_path).write_text(json.dumps(nb, indent=1, ensure_ascii=False),
                             encoding="utf-8", newline="\n")
    return True


# ----------------------------------------------------------------------------------------------
# Shared generated cells
# ----------------------------------------------------------------------------------------------

MODELS_NB_KEYS = ("model_id", "fallback_id", "display", "template", "alt_template",
                  "quant4", "params_b", "batch_start", "gpu", "train_amp")


def models_literal(keys):
    return pprint.pformat(
        {k: {kk: MODELS[k][kk] for kk in MODELS_NB_KEYS} for k in keys},
        width=96, sort_dicts=False)


# combined install: the train stack (LF + unsloth) plus the eval transformers pin plus the
# v5.4 re-pin. Run 1 provenance (training_summary.json) shows LF resolved transformers 5.5.0
# on this exact stack, so the explicit pin cannot fight the resolver.
INSTALL_FULL = subst(r'''# ============================== INSTALL (pinned; eval + train in one stack) ==============================
# LLaMA-Factory pinned + unsloth pinned + the eval transformers pin. Self-verifying: a failed
# !pip does NOT stop Colab's "Run all", so this cell installs, RECONCILES the known version
# clashes, checks the imports itself, and aborts HERE with a clear message on any problem.
import os, importlib, importlib.util, importlib.metadata, subprocess
from packaging.version import parse as _vparse
LF_COMMIT = "@@COMMIT@@"

print("NOTE: this install downgrades torch (~1 GB download) and takes 5-10 minutes, sometimes "
      "with no visible progress. That is NORMAL - do NOT interrupt it or restart the runtime.")

if not os.path.isdir("/content/LLaMA-Factory"):
    !git clone https://github.com/hiyouga/LLaMA-Factory.git /content/LLaMA-Factory
    !cd /content/LLaMA-Factory && git checkout {LF_COMMIT}

if importlib.util.find_spec("llamafactory") is None:
    !pip install -e "/content/LLaMA-Factory[torch,metrics]"
if importlib.util.find_spec("unsloth") is None:
    !pip install "unsloth==@@UNSLOTH@@"

# eval reproducibility pin. Run 1 provenance shows LF's own resolver landed on this exact
# version, so pinning it is a no-op for training and keeps every eval on the frozen stack.
try:
    _tfv = importlib.metadata.version("transformers")
except importlib.metadata.PackageNotFoundError:
    _tfv = "0"
if _tfv != "@@TFPIN@@":
    !pip install --quiet "transformers==@@TFPIN@@"

# RECONCILE datasets: unsloth pulls datasets>4.0 but LLaMA-Factory requires <=4.0.0; pin to
# the overlap both accept.
try:
    _dv = importlib.metadata.version("datasets")
except importlib.metadata.PackageNotFoundError:
    _dv = "0"
if not (_vparse("3.4.1") <= _vparse(_dv) < _vparse("4.0.0")):
    !pip install -q "datasets>=3.4.1,<4.0.0"

@@V54@@

@@SHIM@@

@@TAOSHIM@@

# mixed-kernel guard: if some cell imported torch BEFORE this install changed it on disk,
# the kernel runs one torch while the disk holds another. Fail here, with the fix.
import sys as _sys
_tbase = importlib.metadata.version("torch").split("+")[0]
if "torch" in _sys.modules:
    _mem = _sys.modules["torch"].__version__.split("+")[0]
    if _mem != _tbase:
        raise RuntimeError(
            f"torch {_mem} is loaded in this kernel but torch {_tbase} is now installed on disk "
            "(something imported torch before this install cell). "
            "Fix: Runtime > Restart session, then Run all - nothing is lost.")

importlib.invalidate_caches()
try:
    import llamafactory
except (ImportError, OSError) as e:
    raise RuntimeError(
        "LLaMA-Factory did not import cleanly:\n  " + str(e) + "\n\n"
        "Fix: Runtime > Restart session, then Run all again. If it STILL fails after a "
        "restart, @@CONTACT@@."
    ) from e
if importlib.util.find_spec("unsloth") is None:
    raise RuntimeError("unsloth did not install. Re-run this cell; if it persists, "
                       "Runtime > Restart session and Run all.")

head = subprocess.run(["git", "-C", "/content/LLaMA-Factory", "rev-parse", "HEAD"],
                      capture_output=True, text=True).stdout.strip()
assert head == LF_COMMIT, f"LLaMA-Factory is at {head}, expected pin {LF_COMMIT} - delete /content/LLaMA-Factory and rerun"
print("OK - llamafactory", getattr(llamafactory, "__version__", "(dev)"),
      "| transformers", importlib.metadata.version("transformers"),
      "| datasets", importlib.metadata.version("datasets"), "| pinned at", head)
''', COMMIT=LF_COMMIT, UNSLOTH=UNSLOTH_PIN, TFPIN=TRANSFORMERS_PIN, V54=V54_BLOCK,
     SHIM=LF_SHIM_BLOCK, TAOSHIM=TORCHAO_SHIM_BLOCK)

# eval-only install (github test.ipynb): the frozen eval stack plus the v5.4 re-pin
INSTALL_EVAL_ONLY = subst(r'''# ============================== INSTALL (Colab) ==============================
import os
if 'COLAB_' in ''.join(os.environ.keys()):
    !pip install --quiet unsloth==@@UNSLOTH@@ transformers==@@TFPIN@@

@@V54@@
''', UNSLOTH=UNSLOTH_PIN, TFPIN=TRANSFORMERS_PIN, V54=V54_BLOCK)


GUARDS_CELL = subst(r'''# ============================== GPU ASSERT + DRIVE + SESSION GUARDS ==============================
# torch-free GPU probe: importing torch before the install cell would defeat its
# version reconciliation (audit finding, 2026-07-20). nvidia-smi is the probe.
import subprocess, os, json, uuid, datetime
_q = subprocess.run(['nvidia-smi', '--query-gpu=name,memory.total', '--format=csv,noheader,nounits'],
                    capture_output=True, text=True)
assert _q.returncode == 0 and _q.stdout.strip(), \
    'No GPU runtime! Runtime > Change runtime type > L4 GPU, then Run all again.'
_gname, _gmib = _q.stdout.strip().split('\n')[0].rsplit(',', 1)
assert float(_gmib) >= 20000, (
    f'GPU is {_gname.strip()} ({float(_gmib)/1024:.0f} GiB) - not L4 class. Every eval and '
    'train in this phase runs 4-bit on an L4 or better: Runtime > Change runtime type > L4.')
print(f'GPU OK: {_gname.strip()} ({float(_gmib)/1024:.0f} GiB)')

# EVAL POLICY, mechanical: every eval runs on an L4, full stop. On a bigger GPU (A100 for
# heavy trains) this session TRAINS ONLY; pending evals are deferred and run untouched the
# next time this same notebook is run on an L4 (finished trains skip, so that session is
# evals only). Trains may run on any GPU that passed the size assert above.
EVALS_ALLOWED_HERE = 'L4' in _gname
print('evals in this session: ' + ('YES (L4)' if EVALS_ALLOWED_HERE else
                                   f'DEFERRED (this is {_gname.strip()}, evals run on L4 only)'))

from google.colab import drive
drive.mount('/content/drive')
assert os.path.isdir(DRIVE_ROOT), 'Drive folder not found: ' + DRIVE_ROOT
_v2dir = DRIVE_ROOT + '/' + NEW_DIR_NAME
assert os.path.isdir(_v2dir), 'v2 folder not found: ' + _v2dir

# HF token from Colab secrets (key icon) - needed for gated fallback repos. Harmless if absent.
try:
    from google.colab import userdata
    _hf = userdata.get('HF_TOKEN')
    if _hf:
        os.environ['HF_TOKEN'] = os.environ['HUGGING_FACE_HUB_TOKEN'] = _hf
        print('HF_TOKEN loaded from Colab secrets.')
except Exception:
    pass

# ONE TAB PER RUNNER: two tabs running THIS runner corrupt each other's checkpoints and run
# dirs. Loud warning, not a hard block, so a crashed session never wedges a resume.
os.makedirs(f'{_v2dir}/results', exist_ok=True)
_lock_path = f'{_v2dir}/results/.session_lock_@@FAMKEY@@'
if os.path.isfile(_lock_path):
    try:
        _li = json.load(open(_lock_path, encoding='utf-8'))
        _age_min = (datetime.datetime.now(datetime.timezone.utc)
                    - datetime.datetime.fromisoformat(_li.get('utc'))).total_seconds() / 60
    except Exception:
        _li, _age_min = {}, 1e9
    if _age_min < 360:
        print('!' * 78)
        print(f'!! WARNING: another session started @@NBFILE@@ {_age_min:.0f} min ago (or a '
              'crashed one left its mark).')
        print('!! If you have TWO tabs on this SAME runner: close one. Different family '
              'runners in parallel are fine.')
        print('!! If this is you reconnecting after a disconnect, carry on - that is fine.')
        print('!' * 78)
with open(_lock_path, 'w', encoding='utf-8') as _f:
    json.dump({'session': str(uuid.uuid4())[:8],
               'utc': datetime.datetime.now(datetime.timezone.utc).isoformat()}, _f)

# Optional stamp bookkeeping: checked quietly IF a stamp file exists, silent otherwise.
# The real guards are in-notebook either way: the eval canary aborts a broken stack in
# minutes and the label canary refuses to train on any contamination.
_sp = f'{_v2dir}/lf_configs/gonogo_stamp.json'
_stamps = {}
if os.path.isfile(_sp):
    try:
        _stamps = json.load(open(_sp, encoding='utf-8'))
        assert isinstance(_stamps, dict)
    except Exception:
        _stamps = {}
    for _mk in MODEL_ORDER:
        _st = _stamps.get(_mk)
        _st = _st if isinstance(_st, dict) else {}
        if (_st.get('verdict') == 'PASS' and _st.get('lf_commit') == LF_COMMIT
                and _st.get('template') == MODELS[_mk]['template']):
            print(f'stamp check: PASS on record for {_mk}.')
        else:
            print(f'!! stamp check: {_mk} not green ({_st.get("verdict") or "no stamp"}) '
                  '- running anyway, the canaries below are the real guards.')
''', FAMKEY="@@FAMKEY@@", NBFILE="@@NBFILE@@")


# eval naming helpers layered over the verbatim resolve_model block
EVAL_NAMING_CELL = r'''# ============================== EVAL NAMING (frozen) + RUN_TAG ==============================
''' + EV_CLEAN + r'''
PRECISION = '4bit'          # every load, base or adapter, is the 4-bit NF4 stack (2026-07-31)
LOAD_IN_4BIT = True

''' + EV_RESOLVE + r'''
def _tagged(name):
    # RUN_TAG suffixes EVAL result names only (never adapter folders). Keep it constant
    # between reruns or done-skip and resume cannot find earlier work.
    return name + (('_' + _clean(RUN_TAG)) if RUN_TAG else '')

def _eval_done(run_name, cond):
    return (RESULTS_ROOT / cond / (run_name + '.summary.json')).exists()
'''


CANARY_EOS_PATCH = r'''# ============================== END-OF-TURN PATCH (eos-token templates) ==============================
# The frozen canary reads the end-of-turn from the template's STRING slots. Mistral-family
# templates (ministral3) encode it as the tokenizer's eos token instead, so the frozen
# helper sees '' and wrongly flags the correct label 'SQL</s>' as contaminated (caught live
# 2026-08-02: all four ministral trains refused in seconds, no GPU time lost). These
# overrides keep the science intent EXACTLY (label span = SQL + end-of-turn, train render
# == eval render): the tokenizer's eos_token counts as the end-of-turn when the template
# has no string tail. qwen (string '<|im_end|>') and gemma (string '<end_of_turn>') are
# unaffected. The frozen cell above stays verbatim; these definitions supersede it.
def canary_one(tokenizer, template, row, verbose=False):
    """Render one row exactly as LLaMA-Factory training will; return list of failures."""
    user = p1(row["schema_ddl"], row["question"])
    sql = row["query"].strip()
    msgs = [{"role": "user", "content": user}, {"role": "assistant", "content": sql}]
    prompt_ids, response_ids = template.encode_oneturn(tokenizer, msgs, system="", tools="")
    prompt_txt = tokenizer.decode(prompt_ids)
    label_txt = tokenizer.decode(response_ids)
    eot = eot_of(template)
    _eos = getattr(tokenizer, 'eos_token', '') or ''
    _ok_tails = {'', eot.strip(), _eos, (eot + _eos).strip(), (_eos + eot).strip()}
    fails = []
    if not label_txt.startswith(sql):
        fails.append("label span does not start with the SQL")
    tail = label_txt[len(sql):]
    if tail.strip() not in _ok_tails:
        fails.append(f"label span has extra tokens after SQL: {tail!r} "
                     f"(expected end-of-turn {eot!r} or eos {_eos!r})")
    for bad in FORBIDDEN_IN_LABEL:
        if bad in label_txt.replace(eot, "").replace(_eos, ""):
            fails.append(f"forbidden token {bad!r} inside the label span")
    if INSTRUCTION not in prompt_txt:
        fails.append("p1 INSTRUCTION missing from the prompt")
    if user not in prompt_txt:
        fails.append("rendered user turn is not char-identical to p1")
    for sign in INJECTED_SYSTEM_SIGNS:
        if sign in prompt_txt:
            fails.append(f"injected system text detected: {sign!r}")
    if verbose:
        print("--- prompt (tail) ---"); print(prompt_txt[-400:])
        print("--- label span ---"); print(repr(label_txt))
    return fails, prompt_txt, label_txt

def train_eval_match(tokenizer, template, row):
    """train-v3 invariant, eos-aware: LF's full training text must equal the eval render
    plus SQL plus the end-of-turn, where the end-of-turn may be the eos token."""
    user = p1(row["schema_ddl"], row["question"])
    sql = row["query"].strip()
    msgs = [{"role": "user", "content": user}, {"role": "assistant", "content": sql}]
    prompt_ids, response_ids = template.encode_oneturn(tokenizer, msgs, system="", tools="")
    lf_full = tokenizer.decode(prompt_ids) + tokenizer.decode(response_ids)
    try:
        eval_prompt = tokenizer.apply_chat_template(
            [{"role": "user", "content": user}],
            tokenize=False, add_generation_prompt=True, enable_thinking=False)
    except TypeError:
        eval_prompt = tokenizer.apply_chat_template(
            [{"role": "user", "content": user}], tokenize=False, add_generation_prompt=True)
    _eot = eot_of(template)
    _eos = getattr(tokenizer, 'eos_token', '') or ''
    for _tail in (_eot, _eos, _eot + _eos, _eos + _eot):
        if lf_full == eval_prompt + sql + _tail:
            return True, lf_full, eval_prompt + sql + _tail
    return False, lf_full, eval_prompt + sql + (_eot or _eos)

print('end-of-turn patch active: eos-token templates (ministral3) now canary correctly')
'''


LOADER_TRIPWIRE_CELL = r'''# ============================== LOADER TRIPWIRE (evals run the unsloth stack or not at all) ==============================
# The frozen load_model_for tries unsloth first and falls back to plain transformers on ANY
# exception; the reason is printed to cell output only, which dies with the session. That is
# how one banked base eval (unsloth_gemma-3-12b-it_english_4bit, 2026-08-01) ended up
# loader: transformers with no surviving explanation. The train side already records
# use_unsloth_effective; this is the eval-side equivalent, made mechanical: a base eval must
# come up via 'unsloth' and an adapter eval via 'unsloth(train-stack)', or the step is NOT
# generated or scored. The driver marks it loader_fallback (deferred) in the block report,
# frees the model, and moves on; rerun this colab later to retry (the one observed fallback
# was transient - the same model loaded fine under unsloth three hours earlier and in both
# its trains). The frozen cell above stays verbatim; this wrapper supersedes the name.
class LoaderFallback(Exception):
    pass

_frozen_load_model_for = load_model_for
def load_model_for(job):
    model, tokenizer, tok, loader = _frozen_load_model_for(job)
    _expected = 'unsloth(train-stack)' if job.get('adapter_dir') else 'unsloth'
    if loader != _expected:
        del model, tokenizer, tok
        gc.collect(); torch.cuda.empty_cache()
        raise LoaderFallback(f'loaded via {loader!r}, evals require {_expected!r} '
                             '(the [unsloth unavailable: ...] line above has the reason)')
    return model, tokenizer, tok, loader
print("loader tripwire active: base evals require 'unsloth', adapter evals 'unsloth(train-stack)'")
'''


TEMPLATE_NORMALISE_CELL = r'''# ============================== TEMPLATE NORMALISATION (p1 and nothing else) ==============================
# Found 2026-08-03, by the label canary. A model's own chat_template.jinja may inject a
# vendor system prompt that LLaMA-Factory's training render does not. Ministral-3 injects
# 2,406 characters (535 tokens) of persona, including "you rather ask the user to clarify
# their request", tool-calling instructions, and "always respond in the language they use".
# Gemma 3 and Qwen 3.5 inject nothing at all: 9 and 10 tokens of turn markers.
#
# Unfixed this is two separate faults. Training renders p1 while evaluation renders
# persona + p1, so the canary correctly refuses to train ministral (2026-08-02, four runs).
# And any base eval scores the model on a prompt the study never intended, which is how the
# banked ministral base evals and the July screen were run.
#
# The rule, applied uniformly to every model in the grid: the model sees p1 inside its own
# turn markers and nothing else. LLaMA-Factory's template is the reference on both sides, so
# training and evaluation are identical by construction rather than by luck.
#
# NO-OP wherever the two already agree, which is every gemma and qwen model, and the print
# says so. Self-verifying: if normalisation does not converge it raises instead of running.
_NORM_PROBE_USER = p1('CREATE TABLE "t" (\n  "a" TEXT\n);', 'probe?')
_NORM_PROBE_SQL = 'SELECT a FROM t'


def _norm_eval_ids(tokenizer):
    # what apply_chat_template feeds the model at EVAL time
    _tk = getattr(tokenizer, 'tokenizer', tokenizer)
    try:
        ev = tokenizer.apply_chat_template([{'role': 'user', 'content': _NORM_PROBE_USER}],
                                           tokenize=False, add_generation_prompt=True,
                                           enable_thinking=False)
    except TypeError:
        ev = tokenizer.apply_chat_template([{'role': 'user', 'content': _NORM_PROBE_USER}],
                                           tokenize=False, add_generation_prompt=True)
    return list(_tk(ev, add_special_tokens=False)['input_ids']), ev


def _norm_train_ids(tokenizer, template):
    # what LLaMA-Factory feeds the model in TRAINING
    pids, _ = template.encode_oneturn(
        tokenizer, [{'role': 'user', 'content': _NORM_PROBE_USER},
                    {'role': 'assistant', 'content': _NORM_PROBE_SQL}], system='', tools='')
    return list(pids)


# --- train side. Mutating this tokenizer is the point: it is the one training uses and the
# --- one saved beside the adapter, so the adapter's own eval then matches by construction.
_frozen_get_lf_template = get_lf_template
def get_lf_template(tokenizer, template_name):
    _t = _frozen_get_lf_template(tokenizer, template_name)
    _tr = _norm_train_ids(tokenizer, _t)
    _ev, _txt = _norm_eval_ids(tokenizer)
    if _tr == _ev:
        print(f'template normalise [train {template_name}]: already p1-only '
              f'({len(_tr)} ids), no change')
        return _t
    print(f'template normalise [train {template_name}]: model template DISAGREES')
    print(f'  train {len(_tr)} ids, eval {len(_ev)} ids, {len(_ev) - len(_tr):+d} tokens')
    print(f'  model template head: {_txt[:80]!r}')
    _t.replace_jinja_template = True
    _t.fix_jinja_template(tokenizer)
    _ev2, _txt2 = _norm_eval_ids(tokenizer)
    assert _tr == _ev2, (
        'TEMPLATE NORMALISATION DID NOT CONVERGE: training and evaluation still render '
        f'different tokens ({len(_tr)} vs {len(_ev2)}). DO NOT TRAIN.')
    print(f'  normalised to {len(_ev2)} ids: {_txt2[:80]!r}')
    print('  the adapter will save this chat template, so its eval matches training')
    return _t


# --- eval side. The live tokenizer belongs to a loaded model, so it is NOT handed to
# --- get_template_and_fix_tokenizer (that mutates pad/eos and could desync the embedding
# --- table). A throwaway tokenizer produces the corrected jinja and only that one string is
# --- copied across. Base evals need this; adapter evals already carry the saved template and
# --- this confirms it rather than assuming it.
_NORM_JINJA_CACHE = {}


def _lf_clean_jinja(repo_id, template_name):
    _key = (repo_id, template_name)
    if _key in _NORM_JINJA_CACHE:
        return _NORM_JINJA_CACHE[_key]
    from transformers import AutoTokenizer as _AT
    _scratch = _AT.from_pretrained(repo_id, trust_remote_code=True)
    _tpl = _frozen_get_lf_template(_scratch, template_name)
    _train_ids = _norm_train_ids(_scratch, _tpl)
    _tpl.replace_jinja_template = True
    _tpl.fix_jinja_template(_scratch)
    _NORM_JINJA_CACHE[_key] = (_scratch.chat_template, _train_ids)
    return _NORM_JINJA_CACHE[_key]


_pre_normalise_load_model_for = load_model_for
def load_model_for(job):
    model, tokenizer, tok, loader = _pre_normalise_load_model_for(job)
    # Case-insensitive on purpose (2026-08-04). An adapter job carries base_model straight
    # from the adapter config, and that is lower-cased for the ministral pair
    # ('unsloth/ministral-3-3b-instruct-2512'), while the grid holds the vendor's own casing.
    # Both tests used to be case-sensitive, so the lookup missed, this cell took the LEFT
    # UNCHANGED branch, and the adapter kept the vendor chat template it had saved. Both
    # Ministral-3-3B adapter evals were scored through a 535-token persona that way, while
    # every other adapter in the grid was scored on p1 and nothing else.
    _mid = (job.get('base_model') or job.get('model_id') or '')
    _midl = _mid.lower()
    _entry = next((_m for _m in MODELS.values()
                   if _m['model_id'].lower() == _midl or _m['display'].lower() in _midl), None)
    if _entry is None:
        print(f'  !! template normalise [eval]: NO GRID ENTRY for {_mid!r}, LEFT UNCHANGED.')
        print('  !! If this model IS in the grid, the render is not p1-only and the score '
              'is not comparable. Stop and fix the lookup before banking this run.')
        return model, tokenizer, tok, loader
    _clean_jinja, _train_ids = _lf_clean_jinja(_entry['model_id'], _entry['template'])
    _ev, _txt = _norm_eval_ids(tokenizer)
    if _ev == _train_ids:
        print(f"  template normalise [eval {_entry['template']}]: already p1-only "
              f'({len(_ev)} ids), no change')
        return model, tokenizer, tok, loader
    print(f"  template normalise [eval {_entry['template']}]: chat template DISAGREES with "
          f'the training render ({len(_ev)} vs {len(_train_ids)} ids, '
          f'{len(_ev) - len(_train_ids):+d} tokens)')
    print(f'  was: {_txt[:80]!r}')
    tokenizer.chat_template = _clean_jinja
    _tk = getattr(tokenizer, 'tokenizer', tokenizer)
    if _tk is not tokenizer:
        _tk.chat_template = _clean_jinja
    _ev2, _txt2 = _norm_eval_ids(tokenizer)
    assert _ev2 == _train_ids, (
        'TEMPLATE NORMALISATION DID NOT CONVERGE ON THE EVAL SIDE: '
        f'{len(_ev2)} ids vs the training render {len(_train_ids)}. DO NOT SCORE.')
    print(f'  now: {_txt2[:80]!r}')
    return model, tokenizer, tok, loader


print('template normalisation active: every grid model is prompted with p1 and nothing else')
'''


ONEOFF_TRIPWIRE_CELL = r'''# ============================== LOADER TRIPWIRE (HARD: unsloth or abort) ==============================
# An unsloth number is the entire purpose of this run, so here a fallback is a HARD STOP,
# not a deferral - and 'unsloth(train-stack)' would mean the target resolved as an adapter,
# equally wrong for a base recheck. The frozen loader prints the real failure reason as
# "[unsloth unavailable: ...]" just before falling back; with this stop, that line is now
# sitting right above the error instead of vanishing with the session (which is what buried
# the 2026-08-01 incident). The frozen cell above stays verbatim; this wrapper supersedes
# the name.
_frozen_load_model_for = load_model_for
def load_model_for(job):
    model, tokenizer, tok, loader = _frozen_load_model_for(job)
    if loader != 'unsloth':
        del model, tokenizer, tok
        gc.collect(); torch.cuda.empty_cache()
        raise RuntimeError(
            f"LOADER TRIPWIRE: loaded via {loader!r} - this recheck requires 'unsloth' "
            'exactly. Nothing was generated or scored. Scroll up for the [unsloth '
            'unavailable: ...] line, fix the stack (usually Runtime > Restart session, '
            'then Run all), and try again.')
    return model, tokenizer, tok, loader
print("loader tripwire active (hard): the base load must report 'unsloth'")
'''


RUN_TRAIN_JOB_CELL = subst(r'''# ============================== TRAIN ONE (model, condition) ==============================
def run_train_job(mkey, cond):
    """Train ONE (model, condition) EXACTLY as v2/train/LF_train_colab.ipynb does: same frozen
    YAML from v2/lf_configs, same p1 dataset, same label canary, same llamafactory-cli call,
    same training_summary.json. Returns a status string; the driver catches surprises."""
    import os, json, glob, csv, hashlib, datetime, re, uuid, yaml, subprocess
    M = MODELS[mkey]
    RUN_NAME = f"{M['display']}_{cond}_full_lf"
    RUN_DIR = f"{NEW_DIR}/@@MODELSDIR@@/{RUN_NAME}"
    adapter_dir = f"{RUN_DIR}/adapter"
    TRAIN_FILE = f"{DRIVE_ROOT}/@@V2NAME@@/train data/{cond}/train/spider_{CONDITIONS[cond]}_6948.jsonl"

    if os.path.isfile(f"{RUN_DIR}/training_summary.json"):
        return 'skip (already has training_summary.json)'
    assert os.path.isfile(TRAIN_FILE), 'train file missing: ' + TRAIN_FILE
    IS_RESUME = os.path.isdir(adapter_dir)   # partial run left by a dead session -> resume

    # per-run session lock (warn only)
    os.makedirs(RUN_DIR, exist_ok=True)
    _lock = f"{RUN_DIR}/.session_lock"
    if os.path.isfile(_lock) and not IS_RESUME:
        try:
            _li = json.load(open(_lock, encoding='utf-8'))
            _age = (datetime.datetime.now(datetime.timezone.utc)
                    - datetime.datetime.fromisoformat(_li['utc'])).total_seconds() / 60
        except Exception:
            _age = 1e9
        if _age < 360:
            print(f"  !! WARNING: another session claimed {RUN_NAME} {_age:.0f} min ago - "
                  "if two tabs run this family, close one.")
    with open(_lock, 'w', encoding='utf-8') as _f:
        json.dump({'session': str(uuid.uuid4())[:8],
                   'utc': datetime.datetime.now(datetime.timezone.utc).isoformat()}, _f)

    # --- DATA: p1 alpaca conversion + register (identical to the train notebook) ---
    _rows = [json.loads(l) for l in open(TRAIN_FILE, encoding='utf-8') if l.strip()]
    assert len(_rows) == 6948, f'expected the FULL 6948-row dose, got {len(_rows)} - wrong file?'
    _out = [{"instruction": p1(r["schema_ddl"], r["question"]), "input": "",
             "output": r["query"].strip(), "system": ""} for r in _rows]
    assert all(o["system"] == "" for o in _out), "system field must be empty everywhere"
    assert all(o["output"] and "<" not in o["output"][:1] for o in _out), "suspicious SQL output"
    _probe = _out[0]["instruction"]
    assert _probe.startswith(INSTRUCTION + "\n\n### Database schema:\n"), "p1 layout drifted"
    assert _probe.endswith("\n\n### SQL:"), "p1 layout drifted (tail)"
    ds_name = f"spider_{cond}"
    with open(f"/content/LLaMA-Factory/data/{ds_name}.json", "w", encoding="utf-8") as f:
        json.dump(_out, f, ensure_ascii=False)
    _info_path = "/content/LLaMA-Factory/data/dataset_info.json"
    _info = json.load(open(_info_path, encoding="utf-8"))
    _info[ds_name] = {"file_name": f"{ds_name}.json",
                      "columns": {"prompt": "instruction", "query": "input",
                                  "response": "output", "system": "system"}}
    json.dump(_info, open(_info_path, "w", encoding="utf-8"), indent=2)

    # --- CONFIG: frozen YAML from Drive, resolve the repo, verify EVERY frozen value ---
    cfg = yaml.safe_load(open(f"{NEW_DIR}/lf_configs/{mkey}_{cond}.yaml", encoding="utf-8"))
    cfg["model_name_or_path"] = resolve_repo(M["model_id"], M["fallback_id"])
    for _bad in ("train_on_prompt", "mask_history", "packing", "neat_packing", "max_samples",
                 "loraplus_lr_ratio", "use_dora", "use_rslora", "neftune_noise_alpha", "max_steps"):
        assert _bad not in cfg, f"FROZEN VIOLATION: {_bad} must never appear in a config"
    _allowed = {"model_name_or_path", "quantization_bit", "use_unsloth", "trust_remote_code",
                "stage", "do_train", "finetuning_type", "lora_rank", "lora_alpha", "lora_dropout",
                "lora_target", "dataset", "template", "cutoff_len", "overwrite_cache",
                "preprocessing_num_workers", "default_system", "enable_thinking", "output_dir",
                "logging_steps", "save_steps", "save_total_limit", "overwrite_output_dir",
                "report_to", "per_device_train_batch_size", "gradient_accumulation_steps",
                "learning_rate", "num_train_epochs", "lr_scheduler_type", "warmup_ratio",
                "weight_decay", "optim", "seed", "fp16", "bf16"}
    _extra = set(cfg) - _allowed
    assert not _extra, f"FROZEN VIOLATION: unexpected key(s) in the YAML: {sorted(_extra)}"
    _FROZEN = {"use_unsloth": True, "stage": "sft", "finetuning_type": "lora", "lora_rank": 16,
               "lora_alpha": 16, "lora_dropout": 0.0, "lora_target": "all", "cutoff_len": 4096,
               "per_device_train_batch_size": 1, "gradient_accumulation_steps": 8,
               "learning_rate": 2.0e-4, "num_train_epochs": 2.0, "lr_scheduler_type": "linear",
               "warmup_ratio": 0.03, "weight_decay": 0.01, "optim": "adamw_8bit", "seed": 3407,
               "save_steps": 50, "save_total_limit": 2, "overwrite_output_dir": False,
               "default_system": "", "enable_thinking": False}
    for _k, _v in _FROZEN.items():
        assert cfg.get(_k) == _v, f"FROZEN HYPER VIOLATION: {_k} = {cfg.get(_k)!r}, expected {_v!r}"
    # AMP flag is per model (smoke 2026-08-01: gemma3 dies in the fp16 GradScaler; bf16 for
    # gemma3/ministral3, fp16 for qwen35). Exactly the model's flag, and only that flag.
    _amp = M["train_amp"]
    _other = "bf16" if _amp == "fp16" else "fp16"
    assert cfg.get(_amp) is True and _other not in cfg, (
        f"FROZEN VIOLATION: expected {_amp}: true (and no {_other}) for {mkey} - regenerate configs")
    if M["quant4"]:
        assert cfg.get("quantization_bit") == 4, "quant4 model must set quantization_bit: 4"
    else:
        assert "quantization_bit" not in cfg, "16-bit fallback model must omit quantization_bit"
    assert cfg["dataset"] == f"spider_{cond}" and cfg["output_dir"] == adapter_dir, \
        "config dataset/output_dir does not match this run - regenerate configs with the builder"
    assert cfg["template"] == M["template"], "config template != builder table - regenerate configs"
    os.makedirs("/content/LLaMA-Factory/configs", exist_ok=True)
    with open("/content/LLaMA-Factory/configs/active.yaml", "w", encoding="utf-8") as f:
        yaml.safe_dump(cfg, f, sort_keys=False)

    # --- LABEL CANARY: refuse to train this job if the answer span or render is wrong ---
    from transformers import AutoTokenizer
    tok = AutoTokenizer.from_pretrained(cfg["model_name_or_path"], trust_remote_code=True)
    template = get_lf_template(tok, cfg["template"])
    _fails = []
    for _i, r in enumerate(_rows[:3]):
        _f, _pt, _lt = canary_one(tok, template, r, verbose=(_i == 0))
        _fails += _f
    _okm, _lf, _ev = train_eval_match(tok, template, _rows[0])
    if not _okm:
        print("--- LF training render (tail) ---\n", repr(_lf[-400:]))
        print("--- eval render (tail) ---\n", repr(_ev[-400:]))
        _fails.append(f"train/eval render mismatch - try alt template {M['alt_template']!r} "
                      "(edit the builder, regenerate, rerun GO/NO-GO)")
    if _fails:
        print("LABEL CANARY FAILED - NOT TRAINING this job:\n  - " + "\n  - ".join(sorted(set(_fails))))
        return 'canary_fail (not trained)'
    print("canary OK: answer span = SQL + end-of-turn; p1 intact; no injected system; train==eval render")
    # cutoff audit (recorded in provenance)
    _users = [p1(r["schema_ddl"], r["question"]) for r in _rows]
    _sqls = [r["query"].strip() for r in _rows]
    _ul = [len(x) for x in tok(_users, add_special_tokens=False)["input_ids"]]
    _sl = [len(x) for x in tok(_sqls, add_special_tokens=False)["input_ids"]]
    _pids0, _rids0 = template.encode_oneturn(
        tokenizer=tok, messages=[{"role": "user", "content": _users[0]},
                                 {"role": "assistant", "content": _sqls[0]}], system="", tools="")
    _overhead = (len(_pids0) + len(_rids0)) - (_ul[0] + _sl[0])
    _est = [u + s + _overhead for u, s in zip(_ul, _sl)]
    N_OVER_CUTOFF = sum(e > cfg["cutoff_len"] for e in _est)
    print(f"cutoff audit: longest ~{max(_est)} tok (cutoff {cfg['cutoff_len']}); {N_OVER_CUTOFF} over")

    # --- TRAIN: same command as the train notebook; auto-resumes from the last Drive
    #     checkpoint (overwrite_output_dir: false). Streamed live + per-run log. ---
    LOG_PATH = f"/content/train_log_{RUN_NAME}.txt"
    print(f"training {RUN_NAME} ...  (log -> {LOG_PATH})")
    with open(LOG_PATH, "a", encoding="utf-8") as _lg:
        _proc = subprocess.Popen(["llamafactory-cli", "train", "configs/active.yaml"],
                                 cwd="/content/LLaMA-Factory", stdout=subprocess.PIPE,
                                 stderr=subprocess.STDOUT, text=True, bufsize=1)
        for _line in _proc.stdout:
            print(_line, end=""); _lg.write(_line)
        _proc.wait()
    # the log must survive QUIT_RUNTIME_WHEN_DONE: copy it to the run folder on Drive
    import shutil as _shu
    try:
        _shu.copyfile(LOG_PATH, f"{RUN_DIR}/train_log.txt")
    except OSError:
        pass
    if not os.path.isfile(os.path.join(adapter_dir, "adapter_config.json")):
        _tail = ''
        try:
            _lls = [l.rstrip() for l in open(LOG_PATH, encoding='utf-8', errors='ignore')
                    .read().splitlines() if l.strip()]
            _errs = [l for l in _lls if 'Error' in l or 'Traceback' in l]
            _tail = (_errs[-1] if _errs else (_lls[-1] if _lls else ''))[-220:]
        except OSError:
            pass
        return (f'train_fail (rc={_proc.returncode}; full log on Drive: {RUN_NAME}/train_log.txt; '
                f'last error: {_tail})')

    # --- PROVENANCE: training_summary.json (schema-identical to the train notebook) + CSV ---
    import importlib.metadata as im, torch
    def _pv(pkg):
        try: return im.version(pkg)
        except Exception: return None
    _res = {}
    for _cand in ("train_results.json", "all_results.json"):
        _pp = os.path.join(adapter_dir, _cand)
        if os.path.isfile(_pp):
            _res = json.load(open(_pp)); break
    if not _res:
        return 'train_fail (train_results.json missing - did not complete; no provenance written)'
    _log_txt = open(LOG_PATH, encoding="utf-8", errors="ignore").read()
    _unsloth_fell_back = "Unsloth does not support model type" in _log_txt
    if _unsloth_fell_back:
        print("!! WARNING: Unsloth backend FELL BACK to the standard HF path - recorded.")
    train_loss = _res.get("train_loss"); train_runtime = _res.get("train_runtime")
    resume_note = None
    _rerun_of_finished = (not train_loss) and float(_res.get("train_runtime") or 0) < 60
    if _rerun_of_finished:
        _cks = glob.glob(os.path.join(adapter_dir, "checkpoint-*", "trainer_state.json"))
        _best = max(_cks, key=lambda p: int(re.search(r"checkpoint-(\d+)", p).group(1)), default=None)
        _losses = ([h["loss"] for h in json.load(open(_best)).get("log_history", []) if "loss" in h]
                   if _best else [])
        if _losses:
            train_loss, train_runtime = _losses[-1], None
            resume_note = ("resumed on a finished run (0 new steps); loss = last logged step from "
                           "trainer_state (averaged train_loss was never recorded)")
            print("NOTE:", resume_note)
    if not (train_loss is not None and train_loss > 1e-6):
        return 'INVESTIGATE: train_loss is ~0.0000 (the 0.0000 disaster signature); NO provenance written'
    _jinja = os.path.join(adapter_dir, "chat_template.jinja")
    _jsha = hashlib.sha256(open(_jinja, "rb").read()).hexdigest()[:16] if os.path.isfile(_jinja) else None
    summary = {
      "run_name": RUN_NAME, "condition": cond, "model_id": cfg["model_name_or_path"],
      "dose": "full", "dose_file": TRAIN_FILE, "n_rows": len(_rows),
      "hyperparameters": {
        "load_in_4bit": cfg.get("quantization_bit") == 4, "max_seq_length": cfg["cutoff_len"],
        "lora_r": cfg["lora_rank"], "lora_alpha": cfg["lora_alpha"],
        "lora_dropout": cfg["lora_dropout"], "learning_rate": cfg["learning_rate"],
        "epochs": cfg["num_train_epochs"], "per_device_batch_size": cfg["per_device_train_batch_size"],
        "grad_accum": cfg["gradient_accumulation_steps"], "warmup_ratio": cfg["warmup_ratio"],
        "weight_decay": cfg["weight_decay"], "lr_scheduler": cfg["lr_scheduler_type"],
        "seed": cfg["seed"], "optim": cfg["optim"],
        "loss_on": "responses_only (SQL answer + end-of-turn)"},
      "prompt_version": "p1",
      "notebook_version": "@@NBV@@",
      "instruction_sha256": "@@SHA@@",
      "framework": "llamafactory@@@COMMIT@@",
      "lf_template": cfg["template"], "use_unsloth_requested": True,
      "use_unsloth_effective": not _unsloth_fell_back,
      "tiny_run": False,
      "n_rows_over_cutoff": N_OVER_CUTOFF,
      "resume_note": resume_note,
      "trained_by": "@@NBFILE@@",
      "render_provenance": {"text_construction": "llamafactory template render (canary-verified == "
                            "eval_prompt_render + SQL + EOT)", "chat_template_sha256": _jsha},
      "train_loss": train_loss, "train_runtime_s": train_runtime,
      "versions": {p: _pv(p) for p in ("torch", "transformers", "unsloth", "trl", "peft",
                                       "llamafactory", "bitsandbytes")},
      "gpu": torch.cuda.get_device_name(0) if torch.cuda.is_available() else None,
      "saved_utc": datetime.datetime.now(datetime.timezone.utc).isoformat(),
      "adapter_path": adapter_dir, "merged_16bit_path": None,
    }
    with open(f"{RUN_DIR}/training_summary.json", "w", encoding="utf-8") as f:
        json.dump(summary, f, indent=1, ensure_ascii=False)

    # self-healing CSV: one table for the whole grid
    _ft_dir = f"{NEW_DIR}/@@MODELSDIR@@"
    _hdr = ["run_name","condition","model_id","dose","n_rows","epochs","learning_rate","lora_r",
            "load_in_4bit","train_loss","train_runtime_s","saved_utc","adapter_path","merged_16bit",
            "notebook_version"]
    _rows_csv = []
    for _j in sorted(glob.glob(f"{_ft_dir}/*/training_summary.json")):
        _s = json.load(open(_j, encoding="utf-8")); _h = _s.get("hyperparameters", {})
        _rows_csv.append([_s.get("run_name"), _s.get("condition"), _s.get("model_id"), _s.get("dose"),
                          _s.get("n_rows"), _h.get("epochs"), _h.get("learning_rate"), _h.get("lora_r"),
                          _h.get("load_in_4bit"), _s.get("train_loss"), _s.get("train_runtime_s"),
                          _s.get("saved_utc"), _s.get("adapter_path"),
                          _s.get("merged_16bit_path") or "", _s.get("notebook_version")])
    with open(f"{_ft_dir}/training_summary.csv", "w", newline="", encoding="utf-8") as f:
        _w = csv.writer(f); _w.writerow(_hdr); _w.writerows(_rows_csv)
    return f'trained (loss {train_loss:.4f})'
''', MODELSDIR=MODELS_DIR_NAME, V2NAME=V2_DIR_NAME, NBV=TRAIN_NB_VERSION,
     SHA=INSTRUCTION_SHA16, COMMIT=LF_COMMIT, NBFILE="@@NBFILE@@")


EVAL_BLOCKS_CELL = r'''# ============================== EVAL STEPS (frozen machinery + resilience) ==============================
# Generation and scoring are the frozen eval-v3.2 functions, untouched. This wrapper adds only
# what an unattended night needs: done-skip on summary files, one load for both base
# benchmarks, the download heartbeat, and job-level OOM back-off. Back-off automates the
# frozen CONFIG comment on BATCH_SIZE ("halve if you hit CUDA OOM - checkpointing loses
# nothing"): greedy decoding is batch-invariant (VALIDATE_BATCHING proved batched == single),
# so a halved retry resumes from the checkpoint and only trades speed.

def _run_eval_with_backoff(job, ctx, model, tokenizer, tok, loader, tmpl_sha, start_bsz):
    global BATCH_SIZE
    BATCH_SIZE = start_bsz
    canary_check(job, ctx, model, tokenizer, tok)
    while True:
        try:
            done = generate_run(job, ctx, model, tokenizer, tok)
            break
        except torch.cuda.OutOfMemoryError:
            gc.collect(); torch.cuda.empty_cache()
            assert BATCH_SIZE > 1, 'OOM at batch size 1 - this model needs a bigger GPU'
            BATCH_SIZE = max(1, BATCH_SIZE // 2)
            print(f'    OOM -> resuming this eval from its checkpoint at batch size {BATCH_SIZE}')
    score_run(job, ctx, done, loader, chat_template_sha=tmpl_sha)

def _eval_target_on(target, conds, batch_start, tag):
    """Load `target` (HF id or run folder) once, evaluate it on every condition in `conds`
    that has no summary yet. Returns a list of per-condition status strings."""
    out = []
    info = resolve_model(target)
    todo = [c for c in conds if not _eval_done(_tagged(run_name_for(info, c)), c)]
    if not todo:
        return [f'{c}: skip (already evaluated)' for c in conds]
    if not EVALS_ALLOWED_HERE:
        return [(f'{c}: skip (already evaluated)' if c not in todo else
                 f'{c}: deferred (evals run on L4 only; rerun this colab on an L4)')
                for c in conds]
    model = tokenizer = tok = None
    try:
        print(f'    loading {info["model_id"]} ({info["precision"]}) - heartbeat every 60s '
              'while downloading', flush=True)
        with heartbeat(tag + ' load'):
            model, tokenizer, tok, loader = load_model_for(dict(info, run_name='', eval_cond=todo[0]))
        _tmpl = getattr(tok, 'chat_template', None) or getattr(tokenizer, 'chat_template', None) or ''
        _tmpl_sha = hashlib.sha256(_tmpl.encode('utf-8')).hexdigest()[:16]
        for _c in conds:
            _rn = _tagged(run_name_for(info, _c))
            if _eval_done(_rn, _c):
                out.append(f'{_c}: skip (already evaluated)')
                continue
            job = dict(info, run_name=_rn, eval_cond=_c, mode='run')
            try:
                ctx = get_ctx(_c)
                _run_eval_with_backoff(job, ctx, model, tokenizer, tok, loader, _tmpl_sha, batch_start)
                out.append(f'{_c}: done ({_rn})')
            except Exception as _e:
                out.append(f'{_c}: FAILED {type(_e).__name__}: {str(_e)[:140]}')
                print(f'    !! eval on {_c} failed - {type(_e).__name__}: {_e}')
                print('       (any generations checkpoint is safe; rerun this colab to resume)')
    except LoaderFallback as _e:
        # the tripwire freed the model before raising; nothing was generated or scored
        print(f'    !! {_e}')
        print('       deferring every eval of this target; rerun this colab later to retry')
        out = [(f'{_c}: skip (already evaluated)' if _c not in todo else
                f'{_c}: loader_fallback (deferred) - {str(_e)[:120]}') for _c in conds]
    finally:
        del model, tokenizer, tok
        free_arm(tag)
    return out

def base_eval_block(mkey):
    """Steps 1+2 of a model block: base model, 4-bit, welsh then english, one load."""
    M = MODELS[mkey]
    _repo = resolve_repo(M['model_id'], M['fallback_id'])
    return _eval_target_on(_repo, BASE_EVAL_CONDS, M['batch_start'], mkey + ' base')

def adapter_eval_block(mkey, train_cond):
    """Steps 4/6 of a model block: the freshly trained adapter on its matched benchmark(s),
    on the train-matched 4-bit adapter stack (the locked eval-v3 convention)."""
    M = MODELS[mkey]
    conds = ADAPTER_EVAL_CONDS.get(train_cond, [])
    if not conds:
        return ['skip (no eval conditions configured)']
    run_dir = f"{NEW_DIR}/{MODELS_DIR_NAME}/{M['display']}_{train_cond}_full_lf"
    if not os.path.isfile(f'{run_dir}/adapter/adapter_config.json'):
        return ['skip (no adapter on Drive - its train step has not finished)']
    return _eval_target_on(run_dir, conds, M['batch_start'], f'{mkey} {train_cond} adapter')
'''


DRIVER_CELL = r'''# ============================== THE NIGHT DRIVER ==============================
# One model at a time, screen order; a block finishes before the next model starts.
# Per model: base eval welsh -> base eval english (same load) -> train welsh -> eval welsh
# adapter -> train english -> eval english adapter. Every step done-skips on its summary
# file, so rerunning this colab any time (next CU cycle included) only does missing work.
import traceback
BLOCK_REPORT = []
for _mkey in MODEL_ORDER:
    _M = MODELS[_mkey]
    print('\n' + '=' * 82)
    print(f'MODEL BLOCK: {_mkey} ({_M["display"]})')
    print('=' * 82)
    if os.path.exists('/') and __import__('shutil').disk_usage('/').free / 2**30 < 30:
        print('  free disk under 30 GB -> purging the HF cache before this block')
        purge_hf_cache()
    _steps = []
    try:
        _steps.append(('base evals', base_eval_block(_mkey)))
    except Exception as _e:
        traceback.print_exc()
        _steps.append(('base evals', [f'ERROR {type(_e).__name__}: {str(_e)[:140]}']))
        free_arm(_mkey + ' base evals (error)')
    for _tc in TRAIN_CONDS:
        try:
            _st = run_train_job(_mkey, _tc)
        except Exception as _e:
            traceback.print_exc()
            _st = f'ERROR {type(_e).__name__}: {str(_e)[:140]}'
        _steps.append((f'train {_tc}', [_st]))
        print(f'  -> train {_tc}: {_st}')
        free_arm(f'{_mkey} after train {_tc}')
        try:
            _steps.append((f'eval {_tc} adapter', adapter_eval_block(_mkey, _tc)))
        except Exception as _e:
            traceback.print_exc()
            _steps.append((f'eval {_tc} adapter', [f'ERROR {type(_e).__name__}: {str(_e)[:140]}']))
            free_arm(f'{_mkey} {_tc} adapter (error)')
    BLOCK_REPORT.append((_mkey, _steps))

rebuild_results_csvs()

print('\n' + '#' * 82)
print('RUNNER DONE - block report (rerun this colab any time; finished work skips)')
print('#' * 82)
_n_bad = 0
for _mkey, _steps in BLOCK_REPORT:
    print(f'\n{_mkey}:')
    for _name, _lines in _steps:
        for _l in _lines:
            _bad = any(_w in _l for _w in ('FAILED', 'ERROR', 'INVESTIGATE', 'canary_fail',
                                           'train_fail', 'loader_fallback'))
            _n_bad += int(_bad)
            print(f'  {"!!" if _bad else "ok"} {_name:<22} {_l}')
print('\n' + ('ALL CLEAN - nothing left to do in this runner.' if _n_bad == 0 else
              f'{_n_bad} step(s) need attention (see !! lines above). Failed evals resume '
              'from their checkpoints and failed trains from their 50-step checkpoints: '
              'fix nothing, just Run all again later.'))

# ---- persist the report to Drive, then release the runtime (no idle CU burn) ----
import datetime as _dt
_rep = [f'@@NBFILE@@ block report, written {_dt.datetime.now(_dt.timezone.utc).isoformat()}']
for _mkey, _steps in BLOCK_REPORT:
    _rep.append(_mkey + ':')
    for _name, _lines in _steps:
        for _l in _lines:
            _rep.append(f'  {_name}: {_l}')
_rep.append('ALL CLEAN' if _n_bad == 0 else f'{_n_bad} step(s) need attention')
_rep_path = f'{NEW_DIR}/results/run_report_@@FAMKEY@@.txt'
with open(_rep_path, 'w', encoding='utf-8') as _f:
    _f.write('\n'.join(_rep) + '\n')
print('report saved to Drive:', _rep_path)

if QUIT_RUNTIME_WHEN_DONE:
    print('QUIT_RUNTIME_WHEN_DONE: releasing this Colab runtime now to stop CU spend. '
          'Everything is on Drive; Run all again any time to continue.')
    try:
        from google.colab import runtime as _rt
        _rt.unassign()
    except Exception as _e:
        print('could not release the runtime automatically:', _e)
'''


def runner_config_cell(fam):
    order = FAMILIES[fam]
    return subst(r'''# ============================== CONFIG (@@NBFILE@@, @@RUNV@@) ==============================
# NO input() anywhere in this notebook: edit this cell if you must, then Run all and walk
# away. Rerunning is always safe: finished work skips on its summary files, interrupted
# evals resume from their generation checkpoints, interrupted trains resume from the
# 50-step Drive checkpoints.
import os
# allocator config BEFORE any torch import (sweep v5.1: stops the fragmentation OOMs)
os.environ.setdefault('PYTORCH_CUDA_ALLOC_CONF', 'expandable_segments:True')
os.environ.setdefault('PYTORCH_ALLOC_CONF', 'expandable_segments:True')

RUN_TAG = ''   # optional suffix for EVAL result file names only (this colab runs unattended,
               # so the usual input() naming is deliberately absent). Leave '' for the
               # of-record runs. Keep it the same between reruns or resume cannot find
               # earlier work. Adapter folder names never change.

# This family's block, screen order (large first) so an early death banks the best model:
MODEL_ORDER = @@ORDER@@

# english and welsh only in this phase (spec 2026-07-31). wenglish and engwelsh are enabled
# later with one-line edits here, for example:
#   BASE_EVAL_CONDS += ['wenglish', 'engwelsh']
#   ADAPTER_EVAL_CONDS['welsh'] += ['wenglish', 'engwelsh']
BASE_EVAL_CONDS = ['welsh', 'english']          # steps 1+2 of each block, one load for both
TRAIN_CONDS = ['welsh', 'english']              # steps 3 and 5
ADAPTER_EVAL_CONDS = {'welsh': ['welsh'], 'english': ['english']}   # steps 4 and 6, no cross evals

QUIT_RUNTIME_WHEN_DONE = True   # when the block report is written (finished OR some steps
                                # failed), save it to v2/results/run_report_<family>.txt and
                                # shut this runtime down so it stops spending compute units.
                                # Rerun any time: done work skips, partial work resumes.

# ---- frozen harness constants (eval-v3.2; do not edit) ----
DRIVE_ROOT = '/content/drive/MyDrive/Syn-SQL Spider train  BIRD train'
NEW_DIR_NAME = 'v2'
MODELS_DIR_NAME = 'fine tune models'
NOTEBOOK_VERSION = '@@EVALV@@+@@RUNV@@'
PROMPT_VERSION = 'p1'
CONDS = ('english', 'welsh', 'wenglish', 'engwelsh')
CONDITIONS = {"english": "en", "welsh": "cy", "wenglish": "wen", "engwelsh": "engw"}
N_ITEMS = 2057
MAX_SEQ_LENGTH = 4096
MAX_NEW_TOKENS = 256
BATCH_SIZE = 8            # start value; each job starts at its model's batch_start and the
                          # driver halves it on OOM (greedy decoding is batch-invariant)
SEED = 3407
CANARY_N = 5
VALIDATE_BATCHING = False
QUERY_TIMEOUT_S = 30
LF_COMMIT = "@@COMMIT@@"

INSTRUCTION = ('You are a text-to-SQL system. Given a database schema and a question, '
               'write one valid SQLite query that answers the question. '
               'Output only the SQL query, with no explanation and no markdown.')
import hashlib as _hh
assert _hh.sha256(INSTRUCTION.encode()).hexdigest()[:16] == '@@SHA@@', 'INSTRUCTION drifted from p1!'

MODELS = @@MODELS@@
''', NBFILE=f"RUN_{fam}.ipynb", RUNV=RUNNER_VERSION, EVALV=EVAL_VERSION,
         ORDER=repr(order), COMMIT=LF_COMMIT, SHA=INSTRUCTION_SHA16,
         MODELS=models_literal(order))


def runner_md(fam):
    order = FAMILIES[fam]
    lines = [f"# RUN_{fam} - unattended family runner ({RUNNER_VERSION})", ""]
    lines.append("Click Run all and walk away. No input() anywhere. Run the three family "
                 "runners concurrently in three tabs; never two tabs of the SAME runner.")
    lines.append("")
    lines.append("Models, screen order: " + ", ".join(
        f"{k} (cy {MODELS[k]['screen_cy']})" for k in order) + ".")
    lines.append("")
    lines.append("Per model, in this order, everything 4-bit NF4 on an L4:")
    lines.append("")
    lines.append("1. base model eval on the welsh benchmark")
    lines.append("2. base model eval on the english benchmark (same load)")
    lines.append("3. train the welsh adapter (frozen recipe)")
    lines.append("4. eval the welsh adapter on the welsh benchmark (train-matched stack)")
    lines.append("5. train the english adapter")
    lines.append("6. eval the english adapter on the english benchmark")
    lines.append("")
    lines.append("A block finishes before the next model starts. Results land in v2/results/"
                 "<condition>/ and adapters in v2/fine tune models/, exactly where the v2 eval "
                 "and train notebooks put them. Rerunning a finished colab does nothing; a "
                 "killed one continues where it stopped (generation checkpoints for evals, "
                 "50-step Drive checkpoints for trains).")
    lines.append("")
    lines.append("Generated by v2/build_run_notebooks.py. Never hand-edit; edit the builder "
                 "and regenerate.")
    return "\n".join(lines) + "\n"


RUNNER_NOTES_MD = """## Notes

- Done-skip keys: `v2/results/<cond>/<run>.summary.json` for evals,
  `v2/fine tune models/<run>/training_summary.json` for trains.
- OOM: the driver halves the batch size and resumes the same eval from its checkpoint.
  Trains use the frozen recipe batch (1x8, effective 8) and are untouched.
- The eval canary and the label canary are the guards: a broken stack dies in minutes,
  contaminated training never starts.
- Loader tripwire (run-v9): an eval load that is not on the unsloth stack is deferred
  (`loader_fallback` in the report), never generated or scored. Rerun later to retry.
- wenglish and engwelsh: one-line edits in the config cell (see the comment there).
- Base run names end `_4bit`; adapter runs have exactly one valid stack, so their names
  never carry a precision suffix (frozen eval-v3 naming).
"""


def build_runner(fam):
    cells = [
        md(runner_md(fam)),
        code(runner_config_cell(fam)),
        code(subst(GUARDS_CELL, FAMKEY=fam, NBFILE=f"RUN_{fam}.ipynb")),
        code(subst(INSTALL_FULL, CONTACT="copy the whole line above to Aled")),
        code(E_PRIM),
        code(E_MOUNT),
        code(E_GPU),
        code(LOADER_TRIPWIRE_CELL),
        code(S_HEARTBEAT + "\n" + S_FREE),
        code(EVAL_NAMING_CELL),
        code(E_SCORE),
        code(E_CSV),
        code(T_CANARY_FUNCS + "\n" + T_RESOLVE_REPO),
        code(CANARY_EOS_PATCH),
        code(TEMPLATE_NORMALISE_CELL),
        code(subst(RUN_TRAIN_JOB_CELL, NBFILE=f"RUN_{fam}.ipynb")),
        code(EVAL_BLOCKS_CELL),
        code(subst(DRIVER_CELL, NBFILE=f"RUN_{fam}.ipynb", FAMKEY=fam)),
        md(RUNNER_NOTES_MD),
    ]
    return notebook(cells)


# ----------------------------------------------------------------------------------------------
# SMOKE notebook
# ----------------------------------------------------------------------------------------------

SMOKE_MD = f"""# SMOKE_test_train - one-click L4 smoke test ({SMOKE_VERSION})

Covers all six grid models in one session: 4-bit load with the unsloth loader assert,
think-off render, tiny eval (10 items, english and welsh), VRAM headroom, label canary
(train==eval render match, through the eos-aware override path ministral3 needs), tiny
train (15 steps), adapter save, reload with the train-stack loader assert, 2-item
generate. Temp dirs only: nothing is saved to Drive and everything it writes is deleted
at the end. Output is one PASS or FAIL line per check and a per-model verdict table.

## Order of operations

1. This smoke on an L4: Run all, fix anything red, rerun until green. It proves, for each
   of the six models: it loads 4-bit via unsloth, answers 10 items on the welsh and
   english benchmarks, renders training text exactly as eval will, trains a throwaway
   15-step adapter (a super low dose), saves it, reloads it on the train stack, generates
   with it. Every check is one PASS or FAIL line.
2. Open the three runners in v2/notebooks run-v9/ (RUN_gemma3, RUN_qwen35,
   RUN_ministral3), Run all in each, sleep. Nothing starts on a red smoke.
3. Rerun any colab any time, next cycle included, done work skips.

Generated by v2/build_run_notebooks.py. Never hand-edit.
"""

SMOKE_CONFIG = subst(r'''# ============================== CONFIG (SMOKE, @@SMOKEV@@) ==============================
import os
os.environ.setdefault('PYTORCH_CUDA_ALLOC_CONF', 'expandable_segments:True')
os.environ.setdefault('PYTORCH_ALLOC_CONF', 'expandable_segments:True')

SMOKE_ORDER = @@ORDER@@
SMOKE_N_EVAL = 10        # tiny eval items per benchmark
SMOKE_TRAIN_STEPS = 15   # tiny train steps, local disk only
SMOKE_GEN_N = 2          # post-reload generations
SMOKE_TMP = '/content/smoke_tmp'

# ---- frozen harness constants (eval-v3.2; do not edit) ----
DRIVE_ROOT = '/content/drive/MyDrive/Syn-SQL Spider train  BIRD train'
NEW_DIR_NAME = 'v2'
MODELS_DIR_NAME = 'fine tune models'
NOTEBOOK_VERSION = '@@SMOKEV@@'
PROMPT_VERSION = 'p1'
CONDS = ('english', 'welsh', 'wenglish', 'engwelsh')
CONDITIONS = {"english": "en", "welsh": "cy", "wenglish": "wen", "engwelsh": "engw"}
N_ITEMS = 2057
MAX_SEQ_LENGTH = 4096
MAX_NEW_TOKENS = 256
BATCH_SIZE = 8
SEED = 3407
CANARY_N = 5
VALIDATE_BATCHING = False
QUERY_TIMEOUT_S = 30
LF_COMMIT = "@@COMMIT@@"
RUN_TAG = ''

INSTRUCTION = ('You are a text-to-SQL system. Given a database schema and a question, '
               'write one valid SQLite query that answers the question. '
               'Output only the SQL query, with no explanation and no markdown.')
import hashlib as _hh
assert _hh.sha256(INSTRUCTION.encode()).hexdigest()[:16] == '@@SHA@@', 'INSTRUCTION drifted from p1!'
print('[PASS] p1 sha assert')

MODELS = @@MODELS@@
MODEL_ORDER = SMOKE_ORDER
''', SMOKEV=SMOKE_VERSION, ORDER=repr(SMOKE_ORDER), COMMIT=LF_COMMIT,
     SHA=INSTRUCTION_SHA16, MODELS=models_literal(SMOKE_ORDER))

SMOKE_STACK_CHECK = r'''# ============================== STACK HEALTH (PASS/FAIL) ==============================
import subprocess, sys, importlib.metadata as _md
CHECKS = []
def _chk(name, ok, note=''):
    CHECKS.append((name, bool(ok), note))
    print(f'[{"PASS" if ok else "FAIL"}] {name}' + (f' - {note}' if note else ''))

try:
    import llamafactory
    _chk('llamafactory imports', True, getattr(llamafactory, '__version__', '(dev)'))
except Exception as _e:
    _chk('llamafactory imports', False, f'{type(_e).__name__}: {_e}')
_head = subprocess.run(['git', '-C', '/content/LLaMA-Factory', 'rev-parse', 'HEAD'],
                       capture_output=True, text=True).stdout.strip()
_chk('llamafactory pin', _head == LF_COMMIT, _head[:12])
import importlib.util as _ilu
_chk('unsloth installed', _ilu.find_spec('unsloth') is not None)
def _v(p):
    try: return _md.version(p)
    except Exception: return None
_chk('transformers pinned', _v('transformers') == '5.5.0', str(_v('transformers')))
from packaging.version import parse as _vp
_dv = _v('datasets') or '0'
_chk('datasets in overlap', _vp('3.4.1') <= _vp(_dv) < _vp('4.0.0'), _dv)
for _pkg in ('torchaudio', 'torchvision'):
    _ok = subprocess.run([sys.executable, '-c', 'import ' + _pkg], capture_output=True).returncode == 0
    _chk(_pkg + ' imports clean (v5.4 re-pin)', _ok, _v(_pkg) or 'missing')
'''

SMOKE_BENCH_CHECK = r'''# ============================== BENCHMARKS (PASS/FAIL) ==============================
for _c in ('welsh', 'english'):
    try:
        _ctx = get_ctx(_c)
        _chk(f'{_c} benchmark: {N_ITEMS} rows', len(_ctx['test_data']) == N_ITEMS,
             str(len(_ctx['test_data'])))
    except Exception as _e:
        _chk(f'{_c} benchmark: {N_ITEMS} rows', False, f'{type(_e).__name__}: {str(_e)[:120]}')
'''

SMOKE_DATA_PREP = r'''# ============================== SMOKE TRAIN DATA (welsh, registered once) ==============================
import json as _json
_tf = f'{DRIVE_ROOT}/{NEW_DIR_NAME}/train data/welsh/train/spider_cy_6948.jsonl'
assert os.path.isfile(_tf), 'train file missing: ' + _tf
SMOKE_ROWS = [_json.loads(l) for l in open(_tf, encoding='utf-8') if l.strip()]
_chk('welsh train file: 6948 rows', len(SMOKE_ROWS) == 6948, str(len(SMOKE_ROWS)))
_out = [{"instruction": p1(r["schema_ddl"], r["question"]), "input": "",
         "output": r["query"].strip(), "system": ""} for r in SMOKE_ROWS]
with open('/content/LLaMA-Factory/data/spider_welsh.json', 'w', encoding='utf-8') as _f:
    _json.dump(_out, _f, ensure_ascii=False)
_ip = '/content/LLaMA-Factory/data/dataset_info.json'
_info = _json.load(open(_ip, encoding='utf-8'))
_info['spider_welsh'] = {"file_name": "spider_welsh.json",
                         "columns": {"prompt": "instruction", "query": "input",
                                     "response": "output", "system": "system"}}
_json.dump(_info, open(_ip, 'w', encoding='utf-8'), indent=2)
print('spider_welsh registered for the tiny trains (local only)')
'''

SMOKE_LOOP = r'''# ============================== THE SMOKE LOOP (all six models) ==============================
import shutil as _sh, subprocess as _sp, yaml as _yaml
from transformers import AutoTokenizer

def _shortest_idx(ctx, n):
    td = ctx['test_data']
    return sorted(range(len(td)),
                  key=lambda i: len(td[i]['question']) + len(ctx['DDL'][td[i]['db_id']]))[:n]

for _mkey in MODEL_ORDER:
    _M = MODELS[_mkey]
    print('\n' + '=' * 78)
    print(f'SMOKE: {_mkey} ({_M["display"]})')
    print('=' * 78)
    if _sh.disk_usage('/').free / 2**30 < 30:
        print('  free disk under 30 GB -> purging the HF cache')
        purge_hf_cache()
    torch.cuda.reset_peak_memory_stats()
    _tmp = f'{SMOKE_TMP}/{_mkey}'
    model = tokenizer = tok = None
    _repo = None
    # ---- load base, 4-bit ----
    try:
        _repo = resolve_repo(_M['model_id'], _M['fallback_id'])
        _info = resolve_model(_repo)
        with heartbeat(_mkey + ' load'):
            model, tokenizer, tok, _loader = load_model_for(dict(_info, run_name='smoke',
                                                                 eval_cond='welsh'))
        # loader assert (smoke-v8): a silent transformers fallback is a FAILURE here, not a
        # note - the runners' tripwire would defer every eval of this model, so the smoke
        # must go red on the same condition. The checks below still run for diagnostics.
        _chk(f'{_mkey}: load 4-bit via unsloth', _loader == 'unsloth', _loader)
    except Exception as _e:
        _chk(f'{_mkey}: load 4-bit via unsloth', False, f'{type(_e).__name__}: {str(_e)[:140]}')
        del model, tokenizer, tok
        free_arm(_mkey + ' (load failed)')
        continue
    # ---- think off render (empty think block canary; qwen35 templates pre-close it) ----
    try:
        _r = to_chat_text(tokenizer, 'ping')
        if '<think>' in _r:
            _ok = bool(re.search(r'<think>\s*</think>', _r))
            _note = 'empty think block in the prompt' if _ok else repr(_r[-160:])
        else:
            _ok, _note = True, 'no think tokens in the render'
        _chk(f'{_mkey}: think off render', _ok, _note)
    except Exception as _e:
        _chk(f'{_mkey}: think off render', False, f'{type(_e).__name__}: {str(_e)[:120]}')
    # ---- tiny eval: 10 items, welsh and english, batched like the runners ----
    for _c in ('welsh', 'english'):
        try:
            _ctx = get_ctx(_c)
            _idx = _shortest_idx(_ctx, SMOKE_N_EVAL)
            _preds = _batched_preds(_ctx, _idx, min(_M['batch_start'], SMOKE_N_EVAL),
                                    model, tokenizer, tok)
            _nrun = _ncor = 0
            for _i in _idx:
                if not _preds[_i]:
                    continue
                _ex = _ctx['test_data'][_i]
                _db = _ctx['LOCAL_DB'] / _ex['db_id'] / (_ex['db_id'] + '.sqlite')
                _prows, _err = run_query(_db, _preds[_i])
                if _err is None:
                    _nrun += 1
                    _grows, _gerr = run_query(_db, _ex['query'])
                    if _gerr is None and results_match(_grows, _prows, _ex['query']):
                        _ncor += 1
            _chk(f'{_mkey}: tiny eval {_c}', _nrun > 0,
                 f'{_nrun}/{SMOKE_N_EVAL} runnable, {_ncor} correct')
        except Exception as _e:
            _chk(f'{_mkey}: tiny eval {_c}', False, f'{type(_e).__name__}: {str(_e)[:140]}')
    # ---- VRAM headroom ----
    _peak = torch.cuda.max_memory_reserved() / 2**30
    _tot = torch.cuda.get_device_properties(0).total_memory / 2**30
    _chk(f'{_mkey}: VRAM headroom', _peak <= 0.85 * _tot, f'peak {_peak:.1f} of {_tot:.1f} GiB')
    del model, tokenizer, tok
    free_arm(_mkey + ' after eval')
    # ---- label canary (tokenizer only, frozen canary functions) ----
    _canary_ok = False
    try:
        _tok2 = AutoTokenizer.from_pretrained(_repo, trust_remote_code=True)
        _tpl = get_lf_template(_tok2, _M['template'])
        _fails = []
        for _r2 in SMOKE_ROWS[:3]:
            _f2, _pt, _lt = canary_one(_tok2, _tpl, _r2)
            _fails += _f2
        _okm, _lf, _ev = train_eval_match(_tok2, _tpl, SMOKE_ROWS[0])
        if not _okm:
            _fails.append(f"train/eval render mismatch - try alt template {_M['alt_template']!r}")
            # first-divergence print (smoke-v8): the 2026-08-02 ministral canary_fail
            # printed only the 400-char TAILS of both renders, which matched - the real
            # divergence sat earlier in the string and was invisible. Pin it exactly.
            _dv = next((_j for _j in range(min(len(_lf), len(_ev))) if _lf[_j] != _ev[_j]),
                       min(len(_lf), len(_ev)))
            print(f'    render mismatch: first divergence at char {_dv} '
                  f'(LF text {len(_lf)} chars, eval+SQL+tail {len(_ev)} chars)')
            print(f'    LF   [{max(0, _dv-120)}:{_dv+120}]:', repr(_lf[max(0, _dv-120):_dv+120]))
            print(f'    eval [{max(0, _dv-120)}:{_dv+120}]:', repr(_ev[max(0, _dv-120):_dv+120]))
        _canary_ok = not _fails
        _chk(f'{_mkey}: label canary', _canary_ok, '; '.join(sorted(set(_fails)))[:200])
        del _tok2
    except Exception as _e:
        _chk(f'{_mkey}: label canary', False, f'{type(_e).__name__}: {str(_e)[:160]}')
    # ---- tiny train, 15 steps, LOCAL output only ----
    _adapter_ok = False
    if _canary_ok:
        try:
            _cfg = _yaml.safe_load(open(f'{DRIVE_ROOT}/{NEW_DIR_NAME}/lf_configs/{_mkey}_welsh.yaml',
                                        encoding='utf-8'))
            _cfg['model_name_or_path'] = _repo
            _cfg['output_dir'] = f'{_tmp}/adapter'          # local, never Drive
            _cfg['max_steps'] = SMOKE_TRAIN_STEPS           # tiny-run precedent
            os.makedirs('/content/LLaMA-Factory/configs', exist_ok=True)
            with open('/content/LLaMA-Factory/configs/active.yaml', 'w', encoding='utf-8') as _f:
                _yaml.safe_dump(_cfg, _f, sort_keys=False)
            _log = f'/content/smoke_train_{_mkey}.txt'
            with open(_log, 'a', encoding='utf-8') as _lg:
                _proc = _sp.Popen(['llamafactory-cli', 'train', 'configs/active.yaml'],
                                  cwd='/content/LLaMA-Factory', stdout=_sp.PIPE,
                                  stderr=_sp.STDOUT, text=True, bufsize=1)
                for _line in _proc.stdout:
                    _lg.write(_line)
                    if 'loss' in _line or 'error' in _line.lower():
                        print('   ', _line.rstrip()[:140])
                _proc.wait()
            _adapter_ok = os.path.isfile(f'{_tmp}/adapter/adapter_config.json')
            _chk(f'{_mkey}: tiny train {SMOKE_TRAIN_STEPS} steps + adapter save', _adapter_ok,
                 '' if _adapter_ok else f'rc={_proc.returncode}, tail of {_log}: '
                 + open(_log, encoding='utf-8', errors='ignore').read()[-160:].replace('\n', ' '))
        except Exception as _e:
            _chk(f'{_mkey}: tiny train {SMOKE_TRAIN_STEPS} steps + adapter save', False,
                 f'{type(_e).__name__}: {str(_e)[:160]}')
    else:
        _chk(f'{_mkey}: tiny train {SMOKE_TRAIN_STEPS} steps + adapter save', False,
             'skipped: label canary failed')
    # ---- reload the adapter on the train-matched stack + 2-item generate ----
    if _adapter_ok:
        m2 = t2 = k2 = None
        try:
            _info2 = resolve_model(_tmp)
            with heartbeat(_mkey + ' adapter reload'):
                m2, t2, k2, _loader2 = load_model_for(dict(_info2, run_name='smoke',
                                                           eval_cond='welsh'))
            # adapter evals must sit on the train-matched unsloth stack (smoke-v8)
            _chk(f'{_mkey}: adapter reload via unsloth(train-stack)',
                 _loader2 == 'unsloth(train-stack)', _loader2)
            _ctx = get_ctx('welsh')
            _idx = _shortest_idx(_ctx, SMOKE_GEN_N)
            _ok_gen, _notes = 0, []
            for _i in _idx:
                _ex = _ctx['test_data'][_i]
                _txt = to_chat_text(t2, build_prompt(_ctx, _ex['db_id'], _ex['question']))
                _enc = k2(_txt, return_tensors='pt', add_special_tokens=False).to(m2.device)
                with torch.inference_mode():
                    _o = m2.generate(**_enc, max_new_tokens=128, do_sample=False,
                                     pad_token_id=k2.pad_token_id)
                _g = k2.decode(_o[0][_enc['input_ids'].shape[1]:], skip_special_tokens=True)
                _p = extract_sql(_g)
                if _p and '</think>' not in _g:
                    _ok_gen += 1
                _notes.append(_p[:60] or repr(_g[:60]))
            _chk(f'{_mkey}: adapter reload + {SMOKE_GEN_N} gens', _ok_gen == SMOKE_GEN_N,
                 ' | '.join(_notes)[:180])
        except Exception as _e:
            _chk(f'{_mkey}: adapter reload + {SMOKE_GEN_N} gens', False,
                 f'{type(_e).__name__}: {str(_e)[:160]}')
        finally:
            del m2, t2, k2
            free_arm(_mkey + ' after reload')
    else:
        _chk(f'{_mkey}: adapter reload + {SMOKE_GEN_N} gens', False, 'skipped: no adapter')
    # ---- per-model cleanup: delete everything this model wrote ----
    _sh.rmtree(_tmp, ignore_errors=True)
    free_arm(_mkey + ' end')
'''

SMOKE_VERDICT = r'''# ============================== VERDICT + CLEANUP ==============================
import shutil as _sh
_sh.rmtree(SMOKE_TMP, ignore_errors=True)
for _p in list(__import__('glob').glob('/content/smoke_train_*.txt')):
    try: os.remove(_p)
    except OSError: pass
try:   # the session lock was the smoke's only Drive write; remove it too
    os.remove(f'{DRIVE_ROOT}/{NEW_DIR_NAME}/results/.session_lock_smoke')
except OSError:
    pass
purge_hf_cache()
print('cleanup done: smoke temp dirs, logs and the session lock deleted, HF cache purged. '
      'Nothing this smoke wrote is left on Drive.')

_fails = [(n, note) for n, ok, note in CHECKS if not ok]
print('\n' + '=' * 78)
print(f'SMOKE VERDICT: {len(CHECKS) - len(_fails)}/{len(CHECKS)} checks passed')
print('-' * 78)
print(f'{"model":<16} {"verdict":<8} checks')
for _mk in MODEL_ORDER:
    _mine = [(_n, _ok) for _n, _ok, _ in CHECKS if _n.startswith(_mk + ':')]
    _red = [_n.split(': ', 1)[1] for _n, _ok in _mine if not _ok]
    print(f'{_mk:<16} {"GREEN" if not _red else "RED":<8} '
          f'{len(_mine) - len(_red)}/{len(_mine)}'
          + ('  red: ' + '; '.join(_red)[:110] if _red else ''))
_harn = [(_n, _ok) for _n, _ok, _ in CHECKS
         if not any(_n.startswith(_mk + ':') for _mk in MODEL_ORDER)]
_hred = [_n for _n, _ok in _harn if not _ok]
print(f'{"(harness)":<16} {"GREEN" if not _hred else "RED":<8} '
      f'{len(_harn) - len(_hred)}/{len(_harn)}'
      + ('  red: ' + '; '.join(_hred)[:110] if _hred else ''))
print('-' * 78)
for _n, _note in _fails:
    print(f'  FAIL {_n}' + (f' - {_note}' if _note else ''))
print('=' * 78)
print('ALL GREEN - open the three runners in v2/notebooks run-v9/, Run all in each, sleep.'
      if not _fails else
      'RED - fix the FAIL lines above and rerun this smoke until green. Do not start the '
      'runners on a red smoke.')
'''


def build_smoke():
    cells = [
        md(SMOKE_MD),
        code(SMOKE_CONFIG),
        code(subst(GUARDS_CELL, FAMKEY="smoke", NBFILE="SMOKE_test_train.ipynb")),
        code(subst(INSTALL_FULL, CONTACT="copy the whole line above to Aled")),
        code(SMOKE_STACK_CHECK),
        code(E_PRIM),
        code(E_MOUNT),
        code(SMOKE_BENCH_CHECK),
        code(E_GPU),
        code(S_HEARTBEAT + "\n" + S_FREE),
        code(EVAL_NAMING_CELL),
        code(T_CANARY_FUNCS + "\n" + T_RESOLVE_REPO),
        code(CANARY_EOS_PATCH),
        code(TEMPLATE_NORMALISE_CELL),
        code(SMOKE_DATA_PREP),
        code(SMOKE_LOOP),
        code(SMOKE_VERDICT),
    ]
    return notebook(cells)


# ----------------------------------------------------------------------------------------------
# ONE-OFF: gemma-3-12b english base eval on the unsloth loader + McNemar vs the banked run
# ----------------------------------------------------------------------------------------------
# Why this exists: among the ten banked base evals exactly one - unsloth_gemma-3-12b-it_
# english_4bit (2026-08-01) - records loader: transformers. The frozen eval loader tries
# unsloth first and falls back silently on any exception; the printed reason died with the
# Colab session and no note survives anywhere on Drive. The same model loaded fine under
# unsloth in the baseline sweep, in the welsh base eval three hours earlier, and in both its
# trains, so the failure was transient, not architectural. Both runs share the prompt sha
# AND the live chat-template sha (7de1c58e208eda46), so the rendered prompts were identical;
# the only unverified difference is the quantisation/kernel path. This notebook reruns the
# SAME job on the unsloth loader (distinct run name, own results folder) and answers the
# question with an exact McNemar. It does not replace the banked run and reruns nothing else.

ONEOFF_NB_FILE = "ONEOFF_gemma3_12b_en_unsloth_recheck.ipynb"

ONEOFF_MD = f"""# ONEOFF_gemma3_12b_en_unsloth_recheck - loader recheck ({ONEOFF_VERSION})

One job, one Run all, L4 only: rerun the gemma-3-12b-it english BASE eval on the unsloth
loader and McNemar it against the banked run, which silently fell back to plain
transformers (2026-08-01, reason lost with the session). English only: the welsh side
already ran under unsloth. Run this BEFORE the gemma adapter evals.

Same benchmark (v2/benchmarks/english/test), same p1, same seed 3407, same greedy/256
decode, same pinned stack. Distinct run name (suffix _uv2) and every output lands in
v2/results/loader check/ - the banked artefacts in v2/results/english/ are read-only
input to the final cell and are never touched. The loader tripwire here is a HARD FAIL:
anything but 'unsloth' aborts before generating.

Counts as a gemma-family session (shares the gemma3 session lock): never open this
alongside RUN_gemma3. About 3 h on an L4; generation is checkpointed, so a killed
session resumes. The final cell needs no GPU and writes loader_check_report.txt.

Generated by v2/build_run_notebooks.py. Never hand-edit.
"""

ONEOFF_CONFIG = subst(r'''# ============================== CONFIG (@@NBFILE@@, @@ONEOFFV@@) ==============================
# NO input() anywhere: Run all and walk away. Rerunning is safe: a finished run skips to
# the McNemar cell, an interrupted one resumes from its generations checkpoint.
import os
os.environ.setdefault('PYTORCH_CUDA_ALLOC_CONF', 'expandable_segments:True')
os.environ.setdefault('PYTORCH_ALLOC_CONF', 'expandable_segments:True')

RUN_TAG = 'uv2'   # DO NOT change: makes this run unsloth_gemma-3-12b-it_english_4bit_uv2,
                  # so done-skip and resume can never collide with the banked
                  # unsloth_gemma-3-12b-it_english_4bit (the transformers-fallback run).

MODEL_ORDER = ['gemma3_12b']   # the one job; also keys the stamp check in the guards cell

QUIT_RUNTIME_WHEN_DONE = True   # after the report is written, release the runtime so it
                                # stops spending compute units. Everything is on Drive.

# ---- frozen harness constants (eval-v3.2; do not edit) ----
DRIVE_ROOT = '/content/drive/MyDrive/Syn-SQL Spider train  BIRD train'
NEW_DIR_NAME = 'v2'
MODELS_DIR_NAME = 'fine tune models'
NOTEBOOK_VERSION = '@@EVALV@@+@@ONEOFFV@@'
PROMPT_VERSION = 'p1'
CONDS = ('english', 'welsh', 'wenglish', 'engwelsh')
CONDITIONS = {"english": "en", "welsh": "cy", "wenglish": "wen", "engwelsh": "engw"}
N_ITEMS = 2057
MAX_SEQ_LENGTH = 4096
MAX_NEW_TOKENS = 256
BATCH_SIZE = 8            # start value; the driver sets the model's batch_start and
                          # halves on OOM (greedy decoding is batch-invariant)
SEED = 3407
CANARY_N = 5
VALIDATE_BATCHING = False
QUERY_TIMEOUT_S = 30
LF_COMMIT = "@@COMMIT@@"

INSTRUCTION = ('You are a text-to-SQL system. Given a database schema and a question, '
               'write one valid SQLite query that answers the question. '
               'Output only the SQL query, with no explanation and no markdown.')
import hashlib as _hh
assert _hh.sha256(INSTRUCTION.encode()).hexdigest()[:16] == '@@SHA@@', 'INSTRUCTION drifted from p1!'

MODELS = @@MODELS@@
''', NBFILE=ONEOFF_NB_FILE, ONEOFFV=ONEOFF_VERSION, EVALV=EVAL_VERSION,
     COMMIT=LF_COMMIT, SHA=INSTRUCTION_SHA16, MODELS=models_literal(["gemma3_12b"]))

ONEOFF_L4_HARD = r'''
# ONE-OFF HARD GATE: this notebook only evals, and evals run on L4 only (locked science,
# 2026-07-31). The runners defer non-L4 evals because they also train; a one-off has
# nothing else to do, so on any other GPU it stops HERE, before touching anything.
assert EVALS_ALLOWED_HERE, ('not an L4: this eval-only one-off refuses to run. Runtime > '
                            'Change runtime type > L4 GPU, then Run all again.')
'''

ONEOFF_REDIRECT = r'''# ============================== RESULTS REDIRECT (v2/results/loader check/) ==============================
# Every artefact this one-off writes lands under v2/results/loader check/ - OUTSIDE the
# four condition folders, so the self-healing results_summary rebuild (which scans exactly
# the CONDS folders) can never pick this run up as a duplicate english row, and the banked
# artefacts in v2/results/english/ stay untouched (read-only input to the final cell).
# This must run BEFORE the first get_ctx() call: a context caches its RESULTS_DIR when it
# is created, and the checkpoint, preds, items, summary and README paths all hang off it.
BANKED_RESULTS_ROOT = RESULTS_ROOT                     # v2/results (read-only here)
RESULTS_ROOT = NEW_DIR / 'results' / 'loader check'    # all one-off writes go here
(RESULTS_ROOT / 'english').mkdir(parents=True, exist_ok=True)
print('one-off results root:', RESULTS_ROOT)
'''

ONEOFF_DRIVER = r'''# ============================== THE ONE JOB (generate + score, resumable) ==============================
_M = MODELS['gemma3_12b']
_repo = resolve_repo(_M['model_id'], _M['fallback_id'])
info = resolve_model(_repo)
RN_NEW = _tagged(run_name_for(info, 'english'))
assert RN_NEW == 'unsloth_gemma-3-12b-it_english_4bit_uv2', \
    f'unexpected run name {RN_NEW!r} - RUN_TAG or the naming block changed, do not run'
RN_BANKED = 'unsloth_gemma-3-12b-it_english_4bit'
_banked_sum = BANKED_RESULTS_ROOT / 'english' / (RN_BANKED + '.summary.json')
assert _banked_sum.exists(), 'banked transformers summary not found: ' + str(_banked_sum)

if _eval_done(RN_NEW, 'english'):
    print(f'{RN_NEW} is already complete - skipping straight to the McNemar cell.')
else:
    ctx = get_ctx('english')
    job = dict(info, run_name=RN_NEW, eval_cond='english', mode='run')
    print(f'{RN_NEW}  |  {job["model_id"]}  |  english  |  4bit  |  L4')
    model = tokenizer = tok = None
    try:
        print('loading (heartbeat every 60s while downloading)', flush=True)
        with heartbeat('oneoff load'):
            model, tokenizer, tok, loader = load_model_for(job)
        _tmpl = getattr(tok, 'chat_template', None) or getattr(tokenizer, 'chat_template', None) or ''
        _tmpl_sha = hashlib.sha256(_tmpl.encode('utf-8')).hexdigest()[:16]
        canary_check(job, ctx, model, tokenizer, tok)
        BATCH_SIZE = _M['batch_start']
        while True:
            try:
                done = generate_run(job, ctx, model, tokenizer, tok)
                break
            except torch.cuda.OutOfMemoryError:
                gc.collect(); torch.cuda.empty_cache()
                assert BATCH_SIZE > 1, 'OOM at batch size 1 - this model needs a bigger GPU'
                BATCH_SIZE = max(1, BATCH_SIZE // 2)
                print(f'  OOM -> resuming this eval from its checkpoint at batch size {BATCH_SIZE}')
        score_run(job, ctx, done, loader, chat_template_sha=_tmpl_sha)
    finally:
        del model, tokenizer, tok
        free_arm('oneoff')
'''

ONEOFF_MCNEMAR = subst(r'''# ============================== McNEMAR vs THE BANKED RUN + REPORT (no GPU needed) ==============================
# Paired comparison per the frozen eval machinery: mcnemar_exact below is extracted
# VERBATIM at build time from v2/eval/LF_eval_colab.ipynb (the engine inside
# compare_runs; compare_runs itself resolves summaries inside RESULTS_ROOT/<cond> and
# cannot express this cross-folder pair, so the two summaries are loaded explicitly).
@@MCNEMAR@@
_new = json.loads((RESULTS_ROOT / 'english' / (RN_NEW + '.summary.json')).read_text(encoding='utf-8'))
_old = json.loads(_banked_sum.read_text(encoding='utf-8'))
assert _new.get('loader') == 'unsloth', (
    f'one-off summary records loader {_new.get("loader")!r} - the hard tripwire should '
    'have made this impossible; do not trust this comparison')
assert _old.get('loader') == 'transformers', (
    f'banked summary records loader {_old.get("loader")!r}, expected the transformers '
    'fallback run - wrong file?')
assert _new.get('n_items') == _old.get('n_items') == N_ITEMS, 'item count mismatch'
assert _new.get('instruction_sha256') == _old.get('instruction_sha256'), 'prompt sha mismatch'
_b, _c, _p = mcnemar_exact(_new['correct'], _old['correct'])
_tmpl_note = ('identical' if _new.get('chat_template_sha256') == _old.get('chat_template_sha256')
              else 'DIFFERENT - the render changed, this is no longer a pure loader comparison')
_lines = [
    'loader check - gemma-3-12b-it english base eval, unsloth vs banked transformers fallback',
    'written ' + datetime.datetime.now(datetime.timezone.utc).isoformat() + ' by @@NBREF@@',
    '',
    'A (this run)  ' + RN_NEW,
    (f'   loader {_new["loader"]}, gpu {_new["gpu"]}, acc {_new["execution_accuracy"]:.4f} '
     f'({sum(_new["correct"])}/{_new["n_items"]}), valid {_new["valid_sql_rate"]:.4f}, '
     f'scored {_new["scored_utc"]}'),
    'B (banked)    ' + RN_BANKED,
    (f'   loader {_old["loader"]}, gpu {_old["gpu"]}, acc {_old["execution_accuracy"]:.4f} '
     f'({sum(_old["correct"])}/{_old["n_items"]}), valid {_old["valid_sql_rate"]:.4f}, '
     f'scored {_old["scored_utc"]}'),
    '',
    f'discordant pairs: A right, B wrong = {_b}   |   A wrong, B right = {_c}',
    f'exact two-sided McNemar p = {_p:.5f}'
    + ('   (significant at 0.05)' if _p < 0.05 else '   (not significant at 0.05)'),
    '',
    'chat template sha: ' + f'{_new.get("chat_template_sha256")} vs '
    + f'{_old.get("chat_template_sha256")} ({_tmpl_note})',
    'prompt sha: ' + str(_new.get('instruction_sha256')) + ' (asserted equal)',
    'versions A: ' + str(_new.get('versions')),
    'versions B: ' + str(_old.get('versions')),
    '',
    'reading: the banked run fell back to plain transformers when unsloth failed to load,',
    'for a reason lost with the session output (2026-08-01). Renders were identical (same',
    'prompt sha, same live chat template sha), so the loaders differ only in the',
    'quantisation/kernel path. A small non-significant delta closes the loader question;',
    'a significant one means the banked english number carries a loader effect - in that',
    'case flag it before comparing gemma adapter numbers against the banked base.',
]
_rp = RESULTS_ROOT / 'loader_check_report.txt'
_rp.write_text('\n'.join(_lines) + '\n', encoding='utf-8')
print('\n'.join(_lines))
print('\nreport saved:', _rp)

if QUIT_RUNTIME_WHEN_DONE:
    print('QUIT_RUNTIME_WHEN_DONE: releasing this Colab runtime now to stop CU spend.')
    try:
        from google.colab import runtime as _rt
        _rt.unassign()
    except Exception as _e:
        print('could not release the runtime automatically:', _e)
''', MCNEMAR=E_MCNEMAR.rstrip("\n"), NBREF=f"{ONEOFF_NB_FILE} ({ONEOFF_VERSION})")

ONEOFF_NOTES_MD = """## Notes

- Done-skip key: `v2/results/loader check/english/<run>.summary.json`; the generations
  checkpoint lives next to it, so a killed session resumes with Run all.
- The banked comparison target is read-only:
  `v2/results/english/unsloth_gemma-3-12b-it_english_4bit.summary.json`.
- This notebook shares the gemma3 session lock with RUN_gemma3 on purpose (one
  gemma-family session at a time); the lock warning names this notebook either way.
- `loader_check_report.txt` is the deliverable. Expected: within about a point of the
  banked 0.7453 and not significant, which closes the loader question for good.
- Nothing here touches `v2/results/<condition>/`, the summary CSVs, or the adapters.
"""


def build_oneoff():
    cells = [
        md(ONEOFF_MD),
        code(ONEOFF_CONFIG),
        code(subst(GUARDS_CELL, FAMKEY="gemma3", NBFILE=ONEOFF_NB_FILE).rstrip("\n")
             + "\n" + ONEOFF_L4_HARD),
        code(subst(INSTALL_FULL, CONTACT="copy the whole line above to Aled")),
        code(E_PRIM),
        code(E_MOUNT),
        code(ONEOFF_REDIRECT),
        code(E_GPU),
        code(ONEOFF_TRIPWIRE_CELL),
        code(S_HEARTBEAT + "\n" + S_FREE),
        code(EVAL_NAMING_CELL),
        code(E_SCORE),
        code(T_RESOLVE_REPO),
        code(ONEOFF_DRIVER),
        code(ONEOFF_MCNEMAR),
        md(ONEOFF_NOTES_MD),
    ]
    return notebook(cells)


# ----------------------------------------------------------------------------------------------
# The public github pair
# ----------------------------------------------------------------------------------------------

GH_TEST_MD = f"""# test.ipynb - evaluate any model on any benchmark ({GH_VERSION})

Execution-accuracy evaluation for the Welsh Spider text-to-SQL benchmark. Point the config
cell at a Hugging Face model id, a local LoRA adapter run folder, or a merged model folder,
pick a benchmark, Run all. Scoring executes gold and predicted SQL against the SQLite
databases and compares result sets (order-aware when the gold query has ORDER BY).

Defaults: 4-bit NF4 loading, greedy decoding, seed 3407, batch 8. Generation is
checkpointed after every batch, so a killed session resumes where it stopped.

See README.md for the expected data layout.
"""

GH_TEST_CONFIG = subst(r'''# ============================== CONFIG ==============================
# Edit this cell, then Run all. No other cell needs touching.
ROOT_DIR = '/content/drive/MyDrive/spider-welsh-data'   # folder holding benchmarks/ etc.
MODEL_OR_ADAPTER = 'unsloth/gemma-3-4b-it'   # HF id, adapter run folder, or merged folder
BENCHMARK = 'welsh'          # english / welsh / wenglish / engwelsh
PRECISION = '4bit'           # base models and merged folders: 4bit (default) or 16bit.
                             # LoRA adapters ALWAYS run their train-matched 4-bit stack.
RUN_NAME = ''                # '' = automatic (<model>_<benchmark>[_4bit])

# ---- harness constants (frozen; changing them breaks comparability) ----
DRIVE_ROOT = ROOT_DIR
NEW_DIR_NAME = ''
MODELS_DIR_NAME = 'fine tune models'
NOTEBOOK_VERSION = '@@EVALV@@+@@GHV@@'
PROMPT_VERSION = 'p1'
CONDS = ('english', 'welsh', 'wenglish', 'engwelsh')
N_ITEMS = 2057
MAX_SEQ_LENGTH = 4096
MAX_NEW_TOKENS = 256
BATCH_SIZE = 8               # halve if you hit CUDA OOM (checkpointing loses nothing)
SEED = 3407
CANARY_N = 5
VALIDATE_BATCHING = False
QUERY_TIMEOUT_S = 30

import os
os.environ.setdefault('PYTORCH_CUDA_ALLOC_CONF', 'expandable_segments:True')
os.environ.setdefault('PYTORCH_ALLOC_CONF', 'expandable_segments:True')

assert BENCHMARK in CONDS, f'unknown benchmark {BENCHMARK!r}'
assert PRECISION in ('16bit', '4bit'), 'PRECISION must be 16bit or 4bit'
LOAD_IN_4BIT = (PRECISION == '4bit')

INSTRUCTION = ('You are a text-to-SQL system. Given a database schema and a question, '
               'write one valid SQLite query that answers the question. '
               'Output only the SQL query, with no explanation and no markdown.')
import hashlib as _hh
assert _hh.sha256(INSTRUCTION.encode()).hexdigest()[:16] == '@@SHA@@', 'INSTRUCTION drifted!'
''', EVALV=EVAL_VERSION, GHV=GH_VERSION, SHA=INSTRUCTION_SHA16)

GH_TEST_NAMING = r'''# ============================== MODEL RESOLUTION + NAMING ==============================
''' + EV_CLEAN + "\n" + EV_RESOLVE

GH_TEST_DRIVER = r'''# ============================== RUN THE JOB ==============================
info = resolve_model(MODEL_OR_ADAPTER)
_rn = _clean(RUN_NAME) if RUN_NAME else run_name_for(info, BENCHMARK)
job = dict(info, run_name=_rn, eval_cond=BENCHMARK, mode='run')
_sum = RESULTS_ROOT / BENCHMARK / (_rn + '.summary.json')
if _sum.exists():
    print(f'"{_rn}" is already a completed run:\n  {_sum}\nDelete that run\'s files to redo '
          'it, or set RUN_NAME in the config cell to a fresh name.')
else:
    print(f'{_rn}  |  model: {job["model_id"]}  |  benchmark: {BENCHMARK}  |  '
          f'precision: {job["precision"]}')
    ctx = get_ctx(BENCHMARK)
    model, tokenizer, tok, loader = load_model_for(job)
    _tmpl = getattr(tok, 'chat_template', None) or getattr(tokenizer, 'chat_template', None) or ''
    _tmpl_sha = hashlib.sha256(_tmpl.encode('utf-8')).hexdigest()[:16]
    canary_check(job, ctx, model, tokenizer, tok)
    done = generate_run(job, ctx, model, tokenizer, tok)
    score_run(job, ctx, done, loader, chat_template_sha=_tmpl_sha)
    del model, tokenizer, tok
    gc.collect(); torch.cuda.empty_cache()
'''

GH_TEST_NOTES = """## Notes

- Resume: generations are checkpointed to `results/<benchmark>/<run>.generations.jsonl`
  after every batch. If the session dies, Run all again with the same config.
- Adapters are always evaluated on the exact stack they were trained on: 4-bit mirror
  base + adapter + the adapter's own saved tokenizer. The PRECISION setting applies to
  base models and merged folders only.
- A 5-item canary runs before the full loop; a broken stack costs two minutes, not hours.
- Every `*.summary.json` carries per-item correct/valid vectors, so paired significance
  tests need no GPU.
"""

GH_TRAIN_MD = f"""# train.ipynb - QLoRA fine-tune on any condition ({GH_VERSION})

Trains a LoRA adapter with LLaMA-Factory (Unsloth backend) on one condition of the Welsh
Spider train set, with a frozen recipe: QLoRA r16 alpha16 dropout 0, lr 2e-4 linear,
warmup 0.03, weight decay 0.01, adamw_8bit, 2 epochs, effective batch 8, cutoff 4096,
seed 3407, answer-only loss (the label span is exactly SQL + end-of-turn), checkpoint
every 50 steps.

Pick a model and a condition in the config cell, Run all. A label canary refuses to train
if the chat template injects anything into the answer span or the training render differs
from the eval render. Rerunning resumes from the last checkpoint.

See README.md for the expected data layout.
"""

GH_TRAIN_CONFIG = subst(r'''# ============================== CONFIG ==============================
# Edit this cell, then Run all.
ROOT_DIR = '/content/drive/MyDrive/spider-welsh-data'   # folder holding train data/ etc.
MODEL_KEY = 'gemma3_4b'      # one of the presets below, or set CUSTOM_MODEL
CUSTOM_MODEL = None          # e.g. dict(model_id='org/repo', fallback_id='org/repo',
                             #          display='MyModel', template='qwen3_nothink',
                             #          alt_template='qwen3', quant4=True, gpu='L4')
COND = 'welsh'               # english / welsh / wenglish / engwelsh
TINY_RUN = False             # True = 50 throwaway steps to test the pipeline end to end

MODELS = @@MODELS@@
CONDITIONS = {"english": "en", "welsh": "cy", "wenglish": "wen", "engwelsh": "engw"}

import os
os.environ.setdefault('PYTORCH_CUDA_ALLOC_CONF', 'expandable_segments:True')
os.environ.setdefault('PYTORCH_ALLOC_CONF', 'expandable_segments:True')

assert COND in CONDITIONS, f'unknown condition {COND!r}'
M = CUSTOM_MODEL or MODELS[MODEL_KEY]
REPO = ROOT_DIR
NEW_DIR = ROOT_DIR
RUN_NAME = f"{M['display']}_{COND}_full_lf" + ("_tiny50" if TINY_RUN else "")
RUN_DIR = f"{NEW_DIR}/fine tune models/{RUN_NAME}"
TRAIN_FILE = f"{ROOT_DIR}/train data/{COND}/train/spider_{CONDITIONS[COND]}_6948.jsonl"

INSTRUCTION = ('You are a text-to-SQL system. Given a database schema and a question, '
               'write one valid SQLite query that answers the question. '
               'Output only the SQL query, with no explanation and no markdown.')
import hashlib as _hh
assert _hh.sha256(INSTRUCTION.encode()).hexdigest()[:16] == '@@SHA@@', 'INSTRUCTION drifted!'
print(f'run: {RUN_NAME}\n data: {TRAIN_FILE}\n out: {RUN_DIR}/adapter\n tiny: {TINY_RUN}')
''', MODELS=models_literal(SMOKE_ORDER), SHA=INSTRUCTION_SHA16)

GH_TRAIN_GPU = r'''# ============================== GPU + DRIVE ==============================
# torch-free GPU probe: importing torch before the install cell would defeat its
# version reconciliation.
import subprocess, os
try:
    _gpu_ok = subprocess.run(['nvidia-smi'], capture_output=True).returncode == 0
except FileNotFoundError:
    _gpu_ok = False
assert _gpu_ok, ('No GPU runtime! Runtime > Change runtime type > L4 GPU (T4 fits the 3-4B '
                 'models), then Run all again.')
if 'COLAB_' in ''.join(os.environ.keys()):
    from google.colab import drive
    drive.mount('/content/drive')
assert os.path.isdir(ROOT_DIR), 'Data folder not found: ' + ROOT_DIR + ' - set ROOT_DIR in the config cell.'
assert os.path.isfile(TRAIN_FILE), 'train file missing: ' + TRAIN_FILE

# HF token from Colab secrets (key icon) - needed for gated fallback repos. Harmless if absent.
try:
    from google.colab import userdata
    _hf = userdata.get('HF_TOKEN')
    if _hf:
        os.environ['HF_TOKEN'] = os.environ['HUGGING_FACE_HUB_TOKEN'] = _hf
        print('HF_TOKEN loaded from Colab secrets.')
except Exception:
    pass
'''


def gh_train_recipe_cell():
    lines = [
        "# ============================== FROZEN RECIPE -> active.yaml ==============================",
        "# The recipe below is frozen; only model, dataset and output paths vary. The asserts",
        "# are tripwires against accidental edits.",
        "import os, yaml",
        "cfg = {",
        "    'model_name_or_path': None,   # resolved below",
    ]
    for k, v in FROZEN_TRAIN.items():
        lines.append(f"    {k!r}: {v!r},")
    lines += [
        "}",
        "cfg['model_name_or_path'] = resolve_repo(M['model_id'], M['fallback_id'])",
        "if M.get('quant4', True):",
        "    cfg['quantization_bit'] = 4",
        "cfg['dataset'] = 'spider_' + COND",
        "cfg['template'] = M['template']",
        "cfg['output_dir'] = f'{RUN_DIR}/adapter'",
        "cfg[M.get('train_amp', 'bf16')] = True   # AMP flag per model (bf16 unless proven fp16)",
        "if TINY_RUN:",
        "    cfg['max_steps'] = 50",
        "FROZEN = {'use_unsloth': True, 'stage': 'sft', 'finetuning_type': 'lora', 'lora_rank': 16,",
        "          'lora_alpha': 16, 'lora_dropout': 0.0, 'lora_target': 'all', 'cutoff_len': 4096,",
        "          'per_device_train_batch_size': 1, 'gradient_accumulation_steps': 8,",
        "          'learning_rate': 2.0e-4, 'num_train_epochs': 2.0, 'lr_scheduler_type': 'linear',",
        "          'warmup_ratio': 0.03, 'weight_decay': 0.01, 'optim': 'adamw_8bit', 'seed': 3407,",
        "          'save_steps': 50, 'save_total_limit': 2, 'overwrite_output_dir': False,",
        "          'default_system': '', 'enable_thinking': False}",
        "for _k, _v in FROZEN.items():",
        "    assert cfg.get(_k) == _v, f'FROZEN HYPER VIOLATION: {_k} = {cfg.get(_k)!r}, expected {_v!r}'",
        "os.makedirs('/content/LLaMA-Factory/configs', exist_ok=True)",
        "with open('/content/LLaMA-Factory/configs/active.yaml', 'w', encoding='utf-8') as f:",
        "    yaml.safe_dump(cfg, f, sort_keys=False)",
        "print('config OK ->', cfg['model_name_or_path'], '| template:', cfg['template'],",
        "      '| tiny:', TINY_RUN)",
    ]
    return "\n".join(lines) + "\n"


GH_TRAIN_NOTES = """## Notes

- Resume: checkpoints go to `<run>/adapter/checkpoint-*` every 50 steps. If the session
  dies, Run all again with the same config; training continues from the last checkpoint.
- The label canary aborts before training if the answer span is not exactly
  SQL + end-of-turn, if a system prompt is injected, or if the training render does not
  match the eval render. If it names the alt template, set `template` to that value in
  the config's model entry and rerun.
- Evaluate the finished adapter with test.ipynb: point MODEL_OR_ADAPTER at the run folder.
- `training_summary.json` in the run folder records the full provenance (recipe, versions,
  loss, template hash).
"""

GH_README = f"""# Welsh Spider text-to-SQL: test and train notebooks

Two Colab notebooks for a matched-pair text-to-SQL experiment built from Spider: the same
2,057 test items and 6,948 train rows exist in four conditions that differ only in
language: english (EN question + EN database), welsh (CY + CY), wenglish (CY question +
EN database), engwelsh (EN question + CY database). Scoring is execution accuracy against
SQLite. The model prompt is a fixed English instruction + CREATE TABLE schema text +
question (prompt version p1).

## How to run

1. Put the data folder on Google Drive using the layout below and open the notebooks in
   Colab (GPU runtime: L4 recommended; every published number uses 4-bit NF4 loading).
2. test.ipynb: set ROOT_DIR, a model (HF id or adapter run folder) and a benchmark in the
   config cell, Run all. Results land in results/<benchmark>/.
3. train.ipynb: set ROOT_DIR, a model preset (or a custom entry) and a condition, Run all.
   The adapter lands in fine tune models/<Model>_<condition>_full_lf/adapter.
4. Both notebooks resume after a disconnect: Run all again with the same config.

## Expected data layout

    <ROOT_DIR>/
      benchmarks/<condition>/test/
        test.json            2,057 items: db_id, question, query (gold SQL), sql (parse)
        test_tables.json     schema metadata per database
        test_database/       SQLite databases, one folder per db_id
      train data/<condition>/train/
        spider_<code>_6948.jsonl   code = en / cy / wen / engw
      fine tune models/      written by train.ipynb
      results/               written by test.ipynb

wenglish shares its databases with english, engwelsh with welsh: if a mixed condition has
no test_tables.json or test_database of its own, the notebook falls back to the side it
shares SQL with.

## Frozen settings

Greedy decoding, seed 3407, max 256 new tokens, max sequence length 4096, batch 8.
Recipe: QLoRA r16 alpha16 dropout 0, lr 2e-4 linear, warmup 0.03, weight decay 0.01,
adamw_8bit, 2 epochs, effective batch 8, cutoff 4096, answer-only loss, checkpoints every
50 steps. LLaMA-Factory is pinned to commit {LF_COMMIT[:12]}; unsloth {UNSLOTH_PIN};
transformers {TRANSFORMERS_PIN}. Every result file records its stack, so drift is
detectable.
"""


def build_gh_test():
    cells = [
        md(GH_TEST_MD),
        code(GH_TEST_CONFIG),
        code(INSTALL_EVAL_ONLY),
        code(E_PRIM),
        code(E_MOUNT_GH),
        code(E_GPU),
        code(GH_TEST_NAMING),
        code(E_SCORE),
        code(GH_TEST_DRIVER),
        code(E_CSV),
        md(GH_TEST_NOTES),
    ]
    return notebook(cells)


def build_gh_train():
    cells = [
        md(GH_TRAIN_MD),
        code(GH_TRAIN_CONFIG),
        code(GH_TRAIN_GPU),
        code(subst(INSTALL_FULL, CONTACT="open an issue with the full line above")),
        code(T_RESOLVE_REPO),
        code(T_CELL3),
        code(gh_train_recipe_cell()),
        code(T_CANARY_FUNCS),
        code(CANARY_EOS_PATCH),
        code(T_CANARY_EXEC),
        code(T_CELL6),
        code(T_CELL7),
        md(GH_TRAIN_NOTES),
    ]
    return notebook(cells)


# ----------------------------------------------------------------------------------------------
# main: emit everything, prove determinism with a hash diff, gate the public pair
# ----------------------------------------------------------------------------------------------

def sha(txt):
    return hashlib.sha256(txt.encode("utf-8")).hexdigest()[:16]


def emit(path, txt):
    path = Path(path)
    path.parent.mkdir(parents=True, exist_ok=True)
    old = path.read_text(encoding="utf-8") if path.exists() else None
    if old == txt:
        print(f"  unchanged  {sha(txt)}  {path.name}")
        return False
    print(f"  {'REWROTE  ' if old is not None else 'wrote    '} "
          f"{sha(old) if old is not None else '-' * 16} -> {sha(txt)}  {path.name}")
    path.write_text(txt, encoding="utf-8", newline="\n")
    return True


def main():
    print(f"build_run_notebooks.py {BUILDER_VERSION}")

    # 1) patch the v5.4 install fix into the frozen eval and train notebooks (idempotent)
    print("install-cell patches:")
    for nb_path, marker in ((EVAL_NB, "INSTALL (Colab)"),
                            (TRAIN_NB, "pinned LLaMA-Factory + Unsloth backend")):
        changed = patch_install_cell(nb_path, marker)
        print(f"  {'patched v5.4 into' if changed else 'already patched'}  {Path(nb_path).name}")

    # 1b) both shims go into the train notebook's install cell too, so a manual run of
    # LF_train_colab on any of the six grid models does not die at get_peft_model (lf shim)
    # or at LoRA injection (torchao shim)
    nb = load_nb(TRAIN_NB)
    hits = [c for c in nb["cells"] if c["cell_type"] == "code"
            and "pinned LLaMA-Factory + Unsloth backend" in cell_text(c)]
    assert len(hits) == 1
    changed = False
    for label, marker, block in (
            ("lf shim     ", "lf shim: suffixes for unsloth", LF_SHIM_BLOCK),
            ("torchao shim", "torchao shim (2026-08-04)", TORCHAO_SHIM_BLOCK)):
        if marker not in cell_text(hits[0]):
            new_src = cell_text(hits[0]).rstrip("\n") + "\n\n" + block + "\n"
            hits[0]["source"] = new_src.splitlines(keepends=True)
            changed = True
            print(f"  patched {label} into  {TRAIN_NB.name}")
        else:
            print(f"  {label} already in    {TRAIN_NB.name}")
    if changed:
        Path(TRAIN_NB).write_text(json.dumps(nb, indent=1, ensure_ascii=False),
                                  encoding="utf-8", newline="\n")

    # 2) the frozen YAMLs this builder OWNS (all six grid models; gemma3 taken over
    # 2026-08-01 for the bf16 fix): written on first run, rewritten only when the builder
    # table changes, hash diff printed either way. Old-model YAML files stay untouched.
    print("lf_configs (owned: the six grid models):")
    for mkey in MODELS:
        for cond in CONDITIONS:
            emit(CONFIG_DIR / f"{mkey}_{cond}.yaml", build_yaml(mkey, cond))

    # 3) the six notebooks + the public README. Runners, smoke and the one-off go to
    # NOTEBOOKS_DIR (fresh Drive file ids per generation); the github pair stays put.
    print("notebooks:")
    outputs = {
        NOTEBOOKS_DIR / "SMOKE_test_train.ipynb": build_smoke(),
        NOTEBOOKS_DIR / "RUN_gemma3.ipynb": build_runner("gemma3"),
        NOTEBOOKS_DIR / "RUN_qwen35.ipynb": build_runner("qwen35"),
        NOTEBOOKS_DIR / "RUN_ministral3.ipynb": build_runner("ministral3"),
        NOTEBOOKS_DIR / ONEOFF_NB_FILE: build_oneoff(),
        GITHUB_DIR / "test.ipynb": build_gh_test(),
        GITHUB_DIR / "train.ipynb": build_gh_train(),
    }
    texts = {}
    for path, nb in outputs.items():
        txt = json.dumps(nb, indent=1, ensure_ascii=False)
        assert "@@" not in txt, f"{path.name}: unsubstituted @@token@@ left in the notebook!"
        texts[path] = txt
    texts[GITHUB_DIR / "README.md"] = GH_README

    # public-pair gate BEFORE anything is written: the three github files must be clean
    banned = ["aan_1", "handoff", "localiser", "funnel", r"\baled\b"]
    for path in (GITHUB_DIR / "test.ipynb", GITHUB_DIR / "train.ipynb", GITHUB_DIR / "README.md"):
        low = texts[path].lower()
        for pat in banned:
            hits = re.findall(pat, low) if pat.startswith("\\") else ([pat] if pat in low else [])
            assert not hits, f"PUBLIC LEAK: {pat!r} found in {path.name} - fix the builder"
    print("public-pair gate: aan_1 / HANDOFF / localiser / FUNNEL / Aled all absent")

    for path, txt in texts.items():
        emit(path, txt)

    # 4) YAML self-check: every grid config on disk must match the frozen recipe
    try:
        import yaml
    except ImportError:
        print("pyyaml not installed - YAML self-check skipped (the notebooks re-check in Colab)")
    else:
        n = 0
        for mkey in MODELS:
            for cond in CONDITIONS:
                f = CONFIG_DIR / f"{mkey}_{cond}.yaml"
                assert f.exists(), f"missing grid config: {f.name}"
                cfg = yaml.safe_load(f.read_text(encoding="utf-8"))
                for k, val in FROZEN_TRAIN.items():
                    assert cfg.get(k) == val, f"{f.name}: {k}={cfg.get(k)!r} != frozen {val!r}"
                amp = MODELS[mkey]["train_amp"]
                other = "bf16" if amp == "fp16" else "fp16"
                assert cfg.get(amp) is True and other not in cfg, \
                    f"{f.name}: expected {amp}: true and no {other}"
                assert cfg["template"] == MODELS[mkey]["template"], f"{f.name}: template drift"
                assert cfg["output_dir"] == (
                    f"{DRIVE_V2}/{MODELS_DIR_NAME}/{MODELS[mkey]['display']}_{cond}_full_lf/adapter"
                ), f"{f.name}: output_dir does not target v2/{MODELS_DIR_NAME}/"
                n += 1
        print(f"self-check OK: all {n} grid configs match the frozen recipe and target "
              f"v2/{MODELS_DIR_NAME}/")

    print("done. Run this script again to confirm: every line above must say 'unchanged' "
          "or 'already patched'.")


if __name__ == "__main__":
    main()
