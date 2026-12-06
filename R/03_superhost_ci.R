# 03_superhost_ci.R -- Owner: Kaushik Parthasarathy
# 95% CI for the difference in mean price, Superhost vs. not
# Run from the repo's top folder. Uses data/listings_clean.csv (make it with R/00_get_data.R).
# Save figures to figures/ as PDF, named with this script's number, e.g. figures/03_name.pdf
# Write-up goes in report/sections/03b_superhost_ci.tex

library(ggplot2)
listings <- read.csv("data/listings_clean.csv", stringsAsFactors = FALSE)

# Handout checklist (tick off in WORKPLAN.md as you go):
# [ ] Descriptive statistics for both groups
# [ ] Graphs (side-by-side boxplots or histograms)
# [ ] 95% CI for the difference in means (t.test), with assumption checks
