# 04_proportion_ci.R -- Owner: Kaushik Parthasarathy
# 95% CI for the proportion of listings requiring 30+ minimum nights
# Run from the repo's top folder. Uses data/listings_clean.csv (make it with R/00_get_data.R).
# Save figures to figures/ as PDF, named with this script's number, e.g. figures/04_name.pdf
# Write-up goes in report/sections/03c_proportion_ci.tex

library(ggplot2)
listings <- read.csv("data/listings_clean.csv", stringsAsFactors = FALSE)

# Handout checklist (tick off in WORKPLAN.md as you go):
# [ ] Drop listings with missing minimum_nights (this analysis only)
# [ ] Graph (bar chart)
# [ ] Descriptive statistics: share of the sample requiring 30+ nights
# [ ] 95% CI for the proportion (use the formula from class), with assumption checks (successes and failures >= 10)
