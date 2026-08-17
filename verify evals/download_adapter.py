"""Fetch one adapter from the Hugging Face repository.

    python download_adapter.py Qwen3.5-9B_welsh_full_lf
    python download_adapter.py Qwen3.5-9B_welsh_full_lf --to ./adapters

Needs: pip install huggingface_hub. The repository is private, so log in first
(hf auth login) with an account that has been given access.
"""
import argparse
import os
import sys

from huggingface_hub import snapshot_download

REPO = "Aled-caio/welsh-text2sql-slms-adapters"
RUNS = [
    "gemma-3-4b-it_english_full_lf", "gemma-3-4b-it_welsh_full_lf",
    "gemma-3-12b-it_english_full_lf", "gemma-3-12b-it_welsh_full_lf",
    "Qwen3.5-4B_english_full_lf", "Qwen3.5-4B_welsh_full_lf",
    "Qwen3.5-9B_english_full_lf", "Qwen3.5-9B_welsh_full_lf",
    "Ministral-3-3B-Instruct-2512_english_full_lf", "Ministral-3-3B-Instruct-2512_welsh_full_lf",
    "Ministral-3-8B-Instruct-2512_english_full_lf", "Ministral-3-8B-Instruct-2512_welsh_full_lf",
    "Qwen3.5-4B_welsh_full_lf_s3408",
]


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("run", help="one of the run names, e.g. Qwen3.5-9B_welsh_full_lf")
    ap.add_argument("--to", default=".", help="folder to download into (default: here)")
    args = ap.parse_args()
    if args.run not in RUNS:
        print("unknown run. Choose one of:")
        for r in RUNS:
            print("  " + r)
        sys.exit(1)
    path = snapshot_download(REPO, allow_patterns=[args.run + "/*"], local_dir=args.to)
    print("downloaded to", os.path.join(path, args.run))
    print("the LoRA weights are in", os.path.join(path, args.run, "adapter"))


if __name__ == "__main__":
    main()
