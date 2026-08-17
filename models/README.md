# The 12 adapters

Six models, each trained twice with QLoRA, once on the English training file and once on the Welsh one (in training data/ at the top of the repository). The folder names here are the run names, and they are the same folder names on Hugging Face, where the weights are:

https://huggingface.co/Aled-caio/welsh-text2sql-slms-adapters

Each folder holds the record of that run and nothing heavy: training_summary.json (model, data file, every setting, library versions, GPU, loss, runtime, when it was saved, how many rows were cut at the length limit), adapter_config.json (the LoRA settings), trainer_state.json (the loss curve) and all_results.json (the final numbers). training_summary.csv is all the runs in one table. prompt.txt is the prompt every model was trained and scored with, with its hash.

One recipe for all of them: base model loaded in 4-bit (NF4); LoRA rank 16 and alpha 16; no dropout; learning rate 2e-4; two epochs; effective batch 8; warmup 3 per cent; weight decay 0.01; linear schedule; seed 3407; 8-bit AdamW; loss on the SQL answer only; sequences cut at 4,096 tokens; training arithmetic in bfloat16; each family's own chat template. LLaMA-Factory 0.9.6.dev0 with Unsloth 2026.7.2, transformers 5.5.0, torch 2.10.0, PEFT 0.18.1, TRL 0.24.0, bitsandbytes 0.50.0. The two Gemma models trained on an A100, the other four on an L4, all on Google Colab, 2 to 5 August 2026.

Rows cut at the 4,096-token limit: none in any English run, none in the two Ministral Welsh runs, 18 in each Qwen Welsh run, 82 in each Gemma Welsh run. Welsh takes more tokens than English, and the two sizes of a family share a tokeniser, which is why the counts come in pairs.

The 13th folder, Qwen3.5-4B_welsh_full_lf_s3408, is the one retraining: Qwen 3.5 4B on Welsh again with seed 3408 instead of 3407, the run behind the "about two points" band in the dissertation. Its scores are in results/seed repeat and its weights are on Hugging Face with the others. The intermediate checkpoints of every run are not published anywhere; they are only useful for resuming a training run.
