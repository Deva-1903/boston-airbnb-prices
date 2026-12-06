# STAT 501 Project: Boston Airbnb Prices

**Team:** Deva Anand, Kaushik Parthasarathy, Romasha Guin

**Question:** How does the nightly price of Boston Airbnb listings relate to guest capacity, host status, and neighborhood?

**Who does what, deadlines, and checklists:** see [WORKPLAN.md](WORKPLAN.md).

## Folder layout

```
proposal.pdf / proposal.tex   Proposal (submitted)
WORKPLAN.md                   Task split, checklists, timeline
R/                            One script per analysis (owner in each file's header)
data/                         Raw and cleaned data (made by R/00_get_data.R)
figures/                      PDFs saved by the R scripts
report/main.tex               Final report; pulls in report/sections/*.tex
```

## Getting started

1. Clone the repo:
   ```bash
   git clone https://github.com/Deva-1903/boston-airbnb-prices.git
   cd boston-airbnb-prices
   ```
2. Install the R packages once (in R): `install.packages(c("ggplot2"))`
3. Run R scripts **from the repo's top folder**, so paths like `data/...` work. In RStudio, set the working directory to the repo folder first (Session → Set Working Directory). From a terminal:
   ```bash
   Rscript R/00_get_data.R
   ```
   This writes `data/listings_clean.csv`, which every analysis uses. The raw file is already in `data/`, so the script only downloads it if it's missing.

## Working together with git

Everyone edits **only their own files** (listed in WORKPLAN.md), so pushes don't conflict.

```bash
git pull                     # always first
# ...edit your files...
git add R/05_anova.R figures/05_*.pdf report/sections/03d_anova.tex
git commit -m "ANOVA: boxplots and assumption checks"
git pull --rebase            # pick up teammates' work
git push
```

If `git push` says you don't have permission, ask Deva to add you as a collaborator. Accept the email invite from GitHub.

## Building the report

From `report/`, run `pdflatex main.tex`. Or upload the `report/` and `figures/` folders to Overleaf and compile `main.tex` there.

## Data source and license

Inside Airbnb, Boston, MA, snapshot of September 19, 2026 (https://insideairbnb.com/get-the-data/), licensed CC BY 4.0. Each row is one listing.
