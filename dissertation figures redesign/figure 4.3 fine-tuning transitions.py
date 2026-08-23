"""Figure 4.3 - Question-level transitions after fine-tuning.

Rebuilds dissertation Figure 4.3 (Results, section 4.2) as a clean,
publication-ready PNG.

Caption it supports
-------------------
"Question-level correctness transitions for the two language-matched
conditions: English-trained adapters on English Spider and Welsh-trained
adapters on Welsh Spider. Gains and losses are shown separately for every
model."

Each panel is one language-matched condition. For every model, a question that
was wrong before fine-tuning and right afterwards counts as gained; one that was
right before and wrong afterwards counts as lost. Gains outnumbered losses in
every model in both conditions, and the Welsh condition gained far more.

This is a presentation redesign only; the counts are recomputed from the stored
question-level correctness records with the same definition used in the
dissertation, and asserted against the reported totals.

Data source
-----------
    <repo>/results/english/<run>.summary.json   ("correct": 2,057 booleans)
    <repo>/results/welsh/<run>.summary.json

    base run     : unsloth_<model>_<lang>_4bit
    adapter run  : <model>_<lang>_full_lf_<lang>

Reported check, section 4.2: across the 12,342 Welsh model-item pairs, Welsh
fine-tuning retained 5,330, gained 3,514, lost 612 and left 2,886 incorrect.
The English condition's net gains reproduce the Spider gains in Table 4.5.

Run:
    py -3 "figure 4.3 fine-tuning transitions.py"
"""

from __future__ import annotations

import json
import os
from pathlib import Path

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt
import numpy as np

# ---------------------------------------------------------------------------
# Where the repository lives. Override with the WELSH_T2S_REPO env var.
# ---------------------------------------------------------------------------
DEFAULT_REPO = Path(r"C:\Users\aled_\src\Welsh-Text-2-SQL-with-Small-Languge-Models")
OUT_DIR = Path(__file__).resolve().parent
OUT_PNG = OUT_DIR / "figure 4.3 fine-tuning transitions.png"

N_ITEMS = 2057

# Label, and the file-name stem used by the result files.
MODELS = [
    ("Gemma 3 4B", "gemma-3-4b-it"),
    ("Gemma 3 12B", "gemma-3-12b-it"),
    ("Qwen 3.5 4B", "Qwen3.5-4B"),
    ("Qwen 3.5 9B", "Qwen3.5-9B"),
    ("Ministral 3 3B", "Ministral-3-3B-Instruct-2512"),
    ("Ministral 3 8B", "Ministral-3-8B-Instruct-2512"),
]

# Verified counts (gained, lost) per model, in the order above. Assertion
# target when the result files are present, fallback when they are not.
REPORTED = {
    "english": {
        "gained": np.array([326, 181, 315, 282, 585, 449]),
        "lost": np.array([172, 133, 179, 122, 93, 126]),
    },
    "welsh": {
        "gained": np.array([720, 385, 532, 484, 815, 578]),
        "lost": np.array([66, 99, 126, 115, 81, 125]),
    },
}
# Reported six-model Welsh totals: retained, gained, lost, still incorrect.
REPORTED_WELSH_TOTALS = (5330, 3514, 612, 2886)

PANELS = [
    ("english", "English-trained adapter on English Spider", "#1B6CA8"),
    ("welsh", "Welsh-trained adapter on Welsh Spider", "#D55E00"),
]

# Shared colour system: blue is the English side, vermillion the Welsh side, as
# in Figures 4.1, 4.2 and 4.4. Losses are neutral grey in both panels so the
# panel colour always means "this language", never "this direction".
COL_LOST = "#98A2AC"
COL_TEXT = "#22262B"
COL_GRID = "#DDE2E8"
COL_AXIS = "#9AA3AD"
COL_ZERO = "#5B636C"
COL_MUTED = "#5B636C"


def repo_root() -> Path:
    return Path(os.environ.get("WELSH_T2S_REPO", str(DEFAULT_REPO)))


def _correct(folder: Path, run: str) -> list:
    with open(folder / f"{run}.summary.json", encoding="utf-8") as handle:
        record = json.load(handle)
    flags = record["correct"]
    assert len(flags) == N_ITEMS, f"{run}: expected {N_ITEMS} question records"
    return flags


def load_transitions():
    """Return ({lang: {'gained': .., 'lost': ..}}, source_label)."""
    results = repo_root() / "results"
    if not (results / "welsh").is_dir():
        print(f"[note] {results} not found - using the verified reported counts.")
        return REPORTED, "reported counts"

    out = {}
    for lang, _title, _colour in PANELS:
        folder = results / lang
        gained, lost, totals = [], [], [0, 0, 0, 0]
        for _label, stem in MODELS:
            before = _correct(folder, f"unsloth_{stem}_{lang}_4bit")
            after = _correct(folder, f"{stem}_{lang}_full_lf_{lang}")
            pairs = list(zip(before, after))
            retained = sum(1 for b, a in pairs if b and a)
            gain = sum(1 for b, a in pairs if not b and a)
            loss = sum(1 for b, a in pairs if b and not a)
            still = sum(1 for b, a in pairs if not b and not a)
            assert retained + gain + loss + still == N_ITEMS
            gained.append(gain)
            lost.append(loss)
            totals = [totals[0] + retained, totals[1] + gain,
                      totals[2] + loss, totals[3] + still]
        out[lang] = {"gained": np.array(gained), "lost": np.array(lost)}
        if lang == "welsh":
            assert tuple(totals) == REPORTED_WELSH_TOTALS, "Welsh totals differ from the text"

    for lang in out:
        assert (out[lang]["gained"] == REPORTED[lang]["gained"]).all()
        assert (out[lang]["lost"] == REPORTED[lang]["lost"]).all()
        # Gains outnumbered losses in every model, as reported.
        assert (out[lang]["gained"] > out[lang]["lost"]).all()
    return out, str(results)


def style() -> None:
    """Calibri to match the dissertation, with documented fallbacks."""
    plt.rcParams.update(
        {
            "font.family": "sans-serif",
            "font.sans-serif": ["Calibri", "Carlito", "Arial", "Helvetica", "DejaVu Sans"],
            "font.size": 10.5,
            "axes.titlesize": 12.5,
            "axes.labelsize": 10.5,
            "xtick.labelsize": 10,
            "ytick.labelsize": 10.5,
            "axes.edgecolor": COL_AXIS,
            "text.color": COL_TEXT,
            "axes.labelcolor": COL_TEXT,
            "xtick.color": COL_TEXT,
            "ytick.color": COL_TEXT,
            "figure.facecolor": "white",
            "axes.facecolor": "white",
            "savefig.facecolor": "white",
        }
    )


def build(data):
    labels = [m[0] for m in MODELS]
    y = np.arange(len(labels))

    fig, axes = plt.subplots(
        1, 2, figsize=(8.3, 5.0), sharey=True, constrained_layout=True
    )

    for ax, (lang, title, colour) in zip(axes, PANELS):
        gained = data[lang]["gained"]
        lost = data[lang]["lost"]

        # Diverging bars from a common zero: losses left, gains right.
        ax.barh(y, gained, height=0.56, color=colour, zorder=2)
        ax.barh(y, -lost, height=0.56, color=COL_LOST, zorder=2)

        for row, value in enumerate(gained):
            ax.text(value + 22, row, f"{value:,}", va="center", ha="left",
                    fontsize=9, color=COL_TEXT, zorder=3)
        for row, value in enumerate(lost):
            ax.text(-value - 22, row, f"{value:,}", va="center", ha="right",
                    fontsize=9, color=COL_TEXT, zorder=3)

        ax.axvline(0, color=COL_ZERO, linewidth=1.0, zorder=2)

        # Direction key, in the empty band above the first bar.
        ax.text(-140, -0.62, "lost", va="center", ha="center",
                fontsize=9.5, color=COL_MUTED)
        ax.text(330, -0.62, "gained", va="center", ha="center",
                fontsize=9.5, color=colour, fontweight="bold")

        ax.set_xlim(-310, 900)
        ax.set_xticks(np.arange(-200, 801, 200))
        ax.xaxis.set_major_formatter(lambda v, _pos: f"{abs(v):.0f}")
        ax.grid(axis="x", color=COL_GRID, linewidth=0.8)
        ax.set_axisbelow(True)
        ax.set_title(title, loc="left", fontsize=10.5, color=colour, pad=26)

        for spine in ("top", "right", "left"):
            ax.spines[spine].set_visible(False)
        ax.spines["bottom"].set_color(COL_AXIS)
        ax.spines["bottom"].set_linewidth(0.8)
        ax.tick_params(axis="y", length=0, pad=6)
        ax.tick_params(axis="x", length=3, color=COL_AXIS)

    axes[0].set_yticks(y, labels)
    axes[0].invert_yaxis()
    axes[0].set_ylim(len(labels) - 0.35, -0.72)

    fig.supxlabel("Questions whose answer changed after fine-tuning (count)",
                  fontsize=10.5, color=COL_TEXT)
    fig.suptitle("Gains outnumbered losses in every model, in both languages",
                 x=0.008, ha="left", fontsize=12.5, fontweight="bold")
    return fig


def main() -> None:
    data, source = load_transitions()
    style()
    fig = build(data)
    OUT_DIR.mkdir(parents=True, exist_ok=True)
    fig.savefig(OUT_PNG, dpi=400)
    plt.close(fig)
    print(f"source : {source}")
    print(f"written: {OUT_PNG}")


if __name__ == "__main__":
    main()
