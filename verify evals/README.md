# Verify evals

The adapters are on Hugging Face because their weight files are 99 to 262 MB each and GitHub will not take files that size:

https://huggingface.co/Aled-caio/welsh-text2sql-slms-adapters

One folder per training run there, named exactly as in ../models/: the 12 adapters of the study and the one seed repeat. Each folder has the weights (adapter/adapter_model.safetensors), the LoRA config, the tokeniser files, the loss curve, the training record and the raw training log. The Hugging Face page says how to load one and what prompt to give it. The repository is private for now; email me for access.

download_adapter.py fetches one run. checksums.txt has the sha256 of every weight file, taken from my copies and checked against the copies on Hugging Face.

The five steps for checking an adapter are on the front page of this repository and on the Hugging Face page, the same words in both places.

Not on GitHub or Hugging Face: the training checkpoints (resume state only, about 6 GB); the 140 Welsh-renamed Spider training databases from the machine translation pipeline (about 370 MB); and the public things, which are linked instead: the BIRD Mini-Dev databases, the NLLB-200 model and Spider's own release (links in ../benchmark/README.md and on the front page).
