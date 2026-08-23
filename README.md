# Welsh Text-to-SQL with Small Language Models: a Study of Penalty, Recovery and Transfer

Aled Rowlands, aledcrowlands@gmail.com

This is everything behind my MSc dissertation of the same name (Wrexham University, 2026): the Welsh benchmark I built, the training data, the notebooks that trained and scored the models, every result file, and the analysis and figures. The trained adapters (the small files of extra weights that training adds on top of a downloaded model, leaving the model itself unchanged) are too big for GitHub, so they live on Hugging Face (see = https://huggingface.co/Aled-caio/welsh-text2sql-slms-adapters), and the "verify evals" folder here says how to get one and check it.
This is everything behind my MSc dissertation of the same name (Wrexham University, 2026): the Welsh benchmark I built, the training data, the notebooks that trained and scored the models, every result file, and the analysis and figures. The trained adapters (the small files of extra weights that training adds on top of a downloaded model, leaving the model itself unchanged) are too big for GitHub, so they live on Hugging Face (see = https://huggingface.co/Aled-caio/welsh-text2sql-slms-adapters), and the "verify evals" folder here says how to get one and check it.

The dissertation itself is not in here yet; it will be linked here in due course. The main results are further down under "The main numbers", and every score behind them is in results/.


## How the study ran

I took the test split of Spider (2,147 questions over 40 databases) and dropped one database of long free-text passages. The rest I translated into Welsh at every layer: the questions, the table and column names, the gold SQL (the correct query for each question) and the values stored in the databases. Every gold query was then run against both the English and the Welsh copy of its database and the returned rows compared, so the two benchmarks ask the same questions of the same data. Spider's training split (7,000 rows, of which 6,948 survived the pipeline's checks) was machine translated into Welsh with NLLB-200, a free translation model from Meta, so that models could be trained in either language.

Thirty-three candidate models were screened on 241 Welsh questions (28 produced a scorable run) and six went forward: Gemma 3 at 4B and 12B, Qwen 3.5 at 4B and 9B, and Ministral 3 at 3B and 8B. Each was trained twice with QLoRA under one fixed recipe, once on the English training data and once on the Welsh, giving 12 adapters. (QLoRA is a cheap way of training: the model's own weights are compressed to 4 bits and left untouched, and a small extra set of weights, the adapter, is trained on top.) Every model was then scored three times over: out of the box, after English training and after Welsh training, and each time on both the Welsh and the English questions. Every run used the same prompt, the same 4-bit loading, greedy decoding (the model always takes its single most likely next word, so a run gives the same answer every time) and the same scorer. The scorer measures execution accuracy: the model's query and the gold query are both run, and the answer counts only if the rows match. The same six models in the same three states were also scored on 500 English questions from BIRD Mini-Dev, a harder benchmark, to see whether a gain won on Spider carries over. Claude Opus 4.6 answered the same Spider questions in both languages and the same BIRD questions under the same prompt, as a reference point.

In short: 12 adapters, 57 scores (36 Spider, 18 BIRD, 3 Opus). The 36 Spider scores are six models, three states, two languages; the 18 BIRD scores are six models, three states, English only; the 3 are Opus. Every score has a per-question right/wrong file behind it in results/, so every table in the dissertation can be rebuilt without a GPU. All local training and scoring ran on Google Colab, one L4 or A100 graphics card at a time, between 1 and 6 August 2026; the screening sweep ran on T4 and L4 cards from 22 to 31 July; the Opus runs went through Anthropic's batch API on 6 August.


## The main numbers

Execution accuracy on the 2,057 Spider questions, as the share of questions answered right, so 0.6072 means about 61 in a hundred. First the model as downloaded, in English then Welsh; then after training, English with the English-trained adapter and Welsh with the Welsh-trained one.

Gemma 3 4B: out of the box English 0.6072, Welsh 0.3408; after training English 0.6821, Welsh 0.6587.

Gemma 3 12B: out of the box English 0.7453, Welsh 0.5960; after training English 0.7686, Welsh 0.7351.

Qwen 3.5 4B: out of the box English 0.6835, Welsh 0.5105; after training English 0.7496, Welsh 0.7078.

Qwen 3.5 9B: out of the box English 0.6981, Welsh 0.5678; after training English 0.7759, Welsh 0.7472.

Ministral 3 3B: out of the box English 0.5187, Welsh 0.3369; after training English 0.7579, Welsh 0.6937.

Ministral 3 8B: out of the box English 0.6276, Welsh 0.5367; after training English 0.7846, Welsh 0.7569.

Claude Opus 4.6, no training: English 0.7987, Welsh 0.7749.

The other 31 scores (each of the 12 adapters tested in the language it was not trained in, the 18 BIRD scores, and Opus on BIRD) are in results/results_summary_all.csv, results/bird/results_summary_bird.csv and results/opus/results_summary_frontier.csv.

In file and folder names the same six models appear under their Hugging Face names (gemma-3-4b-it, gemma-3-12b-it, Qwen3.5-4B, Qwen3.5-9B, Ministral-3-3B-Instruct-2512, Ministral-3-8B-Instruct-2512) and, in the config and notebook names, as gemma3_4b, gemma3_12b, qwen35_4b, qwen35_9b, ministral3_3b, ministral3_8b.


## How to check an adapter yourself

This is how I would check one of them. Five steps, the first two need no GPU.

1. Get it. In the GitHub repository run `python "verify evals/download_adapter.py" Qwen3.5-9B_welsh_full_lf` (any of the run names listed in that script works). You get a folder with the adapter inside it.
2. Check it is the file I uploaded. Take the sha256 of adapter/adapter_model.safetensors in that folder and compare it with the line for that run in verify evals/checksums.txt. Same hash, same file.
3. Load it. Copy the loading code from the Hugging Face page (Unsloth, 4-bit) and point it at the folder you downloaded.
4. Ask it something. Take any row of benchmark/welsh/test/test.json, build the prompt exactly as models/prompt.txt shows (the instruction, the CREATE TABLE lines for that database, the question, then ### SQL:) and generate with do_sample=False. You should get SQL back and nothing else. Run that SQL on the database in test_database/ and compare the rows with what the gold query returns.
5. To get the whole score, run code/eval and train/LF_eval_colab.ipynb in Colab with that adapter on benchmark/welsh/test and compare with results/results_summary_all.csv. When I reran one score on the same setup it moved by half a point, so expect that much difference and no more.


## What is where

analysis/ is for short, readable explanations of the results, including the baseline sweep, statistical findings, and question-level comparisons. Raw results belong in results/, while the notebooks and scripts used to produce the analyses belong in code/.

dissertation/ is for the final public dissertation. dissertation/figures/ is for the final rendered figures used in the dissertation. The data behind the figures belongs in results/, while the scripts used to create them belong in code/.

benchmark/ is the Spider test set in English and in Welsh, 2,057 questions and 39 SQLite databases each (the English one is Spider's own test split with the dropped database already removed, so it is ready to use as is). It also holds the links to download the publicly available Spider and BIRD Mini-Dev, and, as an archive, two cross-language test sets that were built but never run.

training data/ is the two 6,948-row training sets in English and Welsh, and the notebook and pipeline output that made the Welsh one.

models/ is the training record for each of the 12 adapters (settings, loss, GPU, runtime, versions) and the exact prompt every model saw. The adapter weights themselves are on Hugging Face: https://huggingface.co/Aled-caio/welsh-text2sql-slms-adapters

results/ is every score: the three summary tables, a folder per benchmark with the per-question files for each of the 57 runs, the one seed-repeat run, the statistics behind the dissertation tables, and the figures with the scripts that draw them.

confirmation/ is two checks on those results, kept as evidence: four early Ministral scores taken before the prompt was fixed, and one score rerun on a different loader.

code/ is the notebooks and scripts that did the work: the training and evaluation notebooks, the builder scripts that generated them, the training configs for LLaMA-Factory (the open-source training library used), the run notebooks as they were run with outputs cleared, and the screening sweep. It also holds the localiser, the small browser tool the Welsh benchmark was checked and finished in.

verify evals/ is how to get an adapter from Hugging Face and check it: the download script, the checksums, and what is not published anywhere.

The licence is the same as Spider's, CC BY-SA 4.0 (see LICENCE).


## Links

Adapters: https://huggingface.co/Aled-caio/welsh-text2sql-slms-adapters

Spider: https://drive.google.com/file/d/1403EGqzIDoHMdQF4c9Bkyl7dZLZ5Wt6J/view?usp=sharing (from https://yale-lily.github.io/spider)

BIRD Mini-Dev: https://bird-bench.oss-cn-beijing.aliyuncs.com/minidev.zip (from https://github.com/bird-bench/mini_dev)

NLLB-200: https://huggingface.co/facebook/nllb-200-distilled-1.3B