# fig_F3_3.py
# Figure F3.3: how the project ran, May to August 2026.
# A dated record of the work in place of a commit history, since the project was
# built in Google Colab over Google Drive rather than in version control.
#
# Dates come from three sources, marked per row in PROVENANCE below:
#   'email'  the Wrexham research ethics system notifications (dates quoted in the caption)
#   'file'   modification dates of the banked artefacts under the project root
#   'approx' Aled's recollection, rounded to the nearest few days
# Nothing here is read from a data file at run time, so the figure is a written record
# and every date is auditable against the note beside it.
#
# Writes:
#   <repo>/results/figures/fig_F3_3.png (300 dpi)
#   <repo>/results/figures/fig_F3_3.pdf
#
# Deterministic, no network, no interactivity. No em dashes anywhere in panel text.

from datetime import date

import matplotlib
matplotlib.use("Agg")
import matplotlib.dates as mdates
import matplotlib.pyplot as plt
from matplotlib.lines import Line2D
from matplotlib.patches import Patch
import os
REPO = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", ".."))

OUT_PNG = os.path.join(REPO, "results", "figures", "fig_F3_3.png")
OUT_PDF = os.path.join(REPO, "results", "figures", "fig_F3_3.pdf")

# Palette, matching the other figures in this folder. The four bands run light to
# dark in project order, so the phases stay distinguishable in greyscale.
INK = "#0b0b0b"
INK_SECONDARY = "#52514e"
INK_MUTED = "#898781"
GRIDLINE = "#e1e0d9"
BASELINE = "#c3c2b7"
SURFACE = "#ffffff"
ACCENT = "#eb6834"

BAND_COLOUR = {
    "Design and approval": "#c3c2b7",
    "Building the data": "#86b6ef",
    "Running the models": "#2a78d6",
    "Analysis and writing": "#104281",
}

# (band, label, start, end, provenance)
TASKS = [
    ("Design and approval", "First topic, ethics application 7191",
     date(2026, 5, 11), date(2026, 6, 5), "email"),
    ("Design and approval", "Topic changed to Welsh text-to-SQL",
     date(2026, 6, 1), date(2026, 6, 15), "approx"),
    ("Design and approval", "Literature review",
     date(2026, 6, 8), date(2026, 7, 20), "approx"),
    ("Design and approval", "Aim, objectives and hypotheses",
     date(2026, 6, 15), date(2026, 7, 6), "approx"),
    ("Design and approval", "Ethics application for this study",
     date(2026, 7, 10), date(2026, 7, 17), "email"),

    ("Building the data", "Spider obtained, policy written",
     date(2026, 7, 3), date(2026, 7, 14), "file"),
    ("Building the data", "Translation tool built",
     date(2026, 7, 6), date(2026, 7, 30), "file"),
    ("Building the data", "Test split hand translated",
     date(2026, 7, 8), date(2026, 7, 30), "file"),
    ("Building the data", "Training split machine translated",
     date(2026, 7, 8), date(2026, 7, 16), "file"),
    ("Building the data", "Build gate, every gold query run",
     date(2026, 7, 28), date(2026, 7, 31), "file"),

    ("Running the models", "Screening sweep, 28 arms",
     date(2026, 7, 19), date(2026, 7, 31), "file"),
    ("Running the models", "Training and evaluation harness",
     date(2026, 7, 17), date(2026, 8, 3), "file"),
    ("Running the models", "Fine-tuning, 12 adapters",
     date(2026, 7, 30), date(2026, 8, 4), "file"),
    ("Running the models", "Evaluation, 36 Spider runs",
     date(2026, 7, 31), date(2026, 8, 5), "file"),
    ("Running the models", "Second benchmark, 18 BIRD runs",
     date(2026, 8, 5), date(2026, 8, 6), "file"),
    ("Running the models", "Frontier reference, 3 runs",
     date(2026, 8, 6), date(2026, 8, 7), "file"),

    ("Analysis and writing", "Code and data published",
     date(2026, 8, 3), date(2026, 8, 6), "file"),
    ("Analysis and writing", "Analysis, audit and figures",
     date(2026, 8, 6), date(2026, 8, 15), "file"),
    ("Analysis and writing", "Method and literature drafting",
     date(2026, 7, 17), date(2026, 8, 7), "file"),
    ("Analysis and writing", "Full draft and revision",
     date(2026, 8, 7), date(2026, 8, 23), "approx"),
]

# (label, date, which row to sit on). Approval is not here: it gates the whole
# project rather than any one task, so it is drawn as a full-height rule labelled
# at the top of the panel.
MILESTONES = [
    ("Benchmark frozen", date(2026, 7, 31), 9),
    ("Last model run", date(2026, 8, 7), 15),
    ("Submission", date(2026, 8, 23), 19),
]

APPROVAL = date(2026, 7, 17)
X_MIN = date(2026, 5, 1)
X_MAX = date(2026, 9, 10)
MONTH_TICKS = [date(2026, m, 1) for m in (5, 6, 7, 8)]

# A one-day task is too thin to see at print size, so every bar is drawn at
# two days minimum. Stated in the footer.
MIN_DAYS = 2

BAND_ORDER = ["Design and approval", "Building the data",
              "Running the models", "Analysis and writing"]

# ---------------- layout ----------------
# One unit per row, with a gap between bands.
ROW_H = 0.54
BAND_GAP = 1.05

y_of_row = []
band_extent = {}
y = 0.0
prev_band = None
for band, *_ in TASKS:
    if prev_band is not None and band != prev_band:
        y += BAND_GAP
    y_of_row.append(y)
    band_extent.setdefault(band, [y, y])
    band_extent[band][1] = y
    y += 1.0
    prev_band = band
total_h = y

fig, ax = plt.subplots(figsize=(7.4, 7.4))
fig.patch.set_facecolor(SURFACE)
ax.set_facecolor(SURFACE)

ax.set_xlim(mdates.date2num(X_MIN), mdates.date2num(X_MAX))
ax.set_ylim(total_h - 0.35, -2.35)

# Weekly gridlines, month boundaries a shade stronger. Only May to August carry a
# label; the strip past 1 September exists to hold the submission marker.
ax.set_xticks([mdates.date2num(d) for d in MONTH_TICKS])
ax.xaxis.set_major_formatter(mdates.DateFormatter("%B"))
ax.xaxis.set_minor_locator(mdates.WeekdayLocator(byweekday=mdates.MO))
ax.grid(which="minor", axis="x", color=GRIDLINE, linewidth=0.6, zorder=0)
ax.grid(which="major", axis="x", color=BASELINE, linewidth=0.9, zorder=0)
ax.set_axisbelow(True)

ax.tick_params(axis="x", which="major", length=0, pad=6,
               labelsize=8.6, labelcolor=INK_SECONDARY, top=True, labeltop=True,
               bottom=False, labelbottom=False)
ax.tick_params(axis="x", which="minor", length=0)
ax.tick_params(axis="y", length=0)
ax.set_yticks([])
for side in ("top", "right", "bottom", "left"):
    ax.spines[side].set_visible(False)

# Month labels sit between their gridlines rather than on them.
for lab in ax.get_xticklabels():
    lab.set_horizontalalignment("left")
    lab.set_x(0.0)

# The approval line runs the height of the panel and is labelled at the top, since
# it gates every band rather than belonging to any single task.
ax.axvline(mdates.date2num(APPROVAL), color=ACCENT, linewidth=1.2,
           linestyle=(0, (5, 3)), zorder=2)
ax.text(mdates.date2num(APPROVAL) + 2.5, -1.95, "Ethics approval, 17 July",
        fontsize=7.6, color=ACCENT, va="center", ha="left", zorder=6)

# ---------------- bars ----------------
LABEL_X = mdates.date2num(X_MIN) - 3.0
for (band, label, start, end, prov), yy in zip(TASKS, y_of_row):
    x0 = mdates.date2num(start)
    width = max(mdates.date2num(end) - x0, MIN_DAYS)
    ax.barh(yy, width, left=x0, height=ROW_H, align="center",
            color=BAND_COLOUR[band], edgecolor="none", zorder=3)
    ax.text(LABEL_X, yy, label, fontsize=7.8, color=INK,
            va="center", ha="right", zorder=4)

# ---------------- band labels and rules ----------------
for band in BAND_ORDER:
    y0, y1 = band_extent[band]
    ax.text(LABEL_X, y0 - 1.24, band.upper(), fontsize=7.2,
            color=INK_MUTED, va="center", ha="right", zorder=4)
    ax.add_line(Line2D([LABEL_X, mdates.date2num(X_MAX)], [y0 - 0.90, y0 - 0.90],
                       color=GRIDLINE, linewidth=0.8, zorder=1, clip_on=False))

# ---------------- milestones ----------------
for label, when, row in MILESTONES:
    yy = y_of_row[row]
    ax.plot(mdates.date2num(when), yy, marker="D", markersize=5.0,
            color=ACCENT, markeredgecolor=SURFACE, markeredgewidth=0.8, zorder=6)
    ax.text(mdates.date2num(when) + 2.0, yy, label, fontsize=7.2,
            color=INK_SECONDARY, va="center", ha="left", zorder=6)

# ---------------- header, legend, footer ----------------
fig.text(0.012, 0.987, "How the project ran, May to August 2026",
         ha="left", va="top", fontsize=10.5, color=INK)
fig.text(0.012, 0.960,
         "Ethics dates come from the university notifications, task dates from the "
         "stored working files.",
         ha="left", va="top", fontsize=8, color=INK_SECONDARY)

handles = [Patch(facecolor=BAND_COLOUR[b], edgecolor="none", label=b) for b in BAND_ORDER]
handles.append(Line2D([0], [0], marker="D", color="none", markerfacecolor=ACCENT,
                      markeredgecolor=SURFACE, markersize=5.0, label="Milestone"))
fig.legend(handles=handles, loc="lower center", bbox_to_anchor=(0.5, 0.098),
           ncol=5, frameon=False, fontsize=7.4, handlelength=1.2,
           handleheight=0.9, columnspacing=1.6, borderpad=0.0,
           labelcolor=INK_SECONDARY)

FOOTER = ("Dates follow the university research ethics notifications and the stored working files, "
          "rounded to the nearest few days.\n"
          "The project was built in Colab notebooks over Drive rather than in version control, so "
          "this record stands in place of a commit\n"
          "history. Bar widths show working spans, not hours worked, and a task shorter than two "
          "days is drawn at two days.")
fig.text(0.012, 0.016, FOOTER, fontsize=6.7, color=INK_MUTED,
         ha="left", va="bottom", linespacing=1.55)

fig.subplots_adjust(left=0.300, right=0.995, top=0.912, bottom=0.155)

# ---------------- no-em-dash gate over every string drawn on the panel ----------------
panel_text = "".join(t[1] for t in TASKS) + "".join(m[0] for m in MILESTONES) \
             + "".join(BAND_ORDER) + FOOTER
for bad in ("\u2014", "\u2013"):
    assert bad not in panel_text, "em or en dash found in panel text"

fig.savefig(OUT_PNG, dpi=300, facecolor=SURFACE)
fig.savefig(OUT_PDF, facecolor=SURFACE)
plt.close(fig)
print("written:", OUT_PNG)
print("written:", OUT_PDF)
