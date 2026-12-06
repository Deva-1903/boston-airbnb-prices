# 05_anova.R -- Owner: Romasha Guin
# One-way ANOVA: price across Dorchester, Downtown, Back Bay, Roxbury, South End
# Run from the repo's top folder. Uses data/listings_clean.csv (make it with R/00_get_data.R).
# Save figures to figures/ as PDF, named with this script's number, e.g. figures/05_name.pdf
# Write-up goes in report/sections/03d_anova.tex

library(ggplot2)
listings <- read.csv("data/listings_clean.csv", stringsAsFactors = FALSE)

# Handout checklist (tick off in WORKPLAN.md as you go):
# [ ] Keep only the 5 neighborhoods above
# [ ] Side-by-side boxplots
# [ ] Assumption checks (independence, normality within groups, largest SD / smallest SD < 2)
# [ ] ANOVA F-test (aov, summary)
# [ ] If significant: Tukey multiple comparisons (TukeyHSD), explained in dollars
