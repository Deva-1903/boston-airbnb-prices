# 02_regression.R -- Owner: Deva Anand
# Linear regression: price vs. accommodates (number of guests)
# Run from the repo's top folder. Uses data/listings_clean.csv (make it with R/00_get_data.R).
# Save figures to figures/ as PDF, named with this script's number, e.g. figures/02_name.pdf
# Write-up goes in report/sections/03a_regression.tex

library(ggplot2)
listings <- read.csv("data/listings_clean.csv", stringsAsFactors = FALSE)

# Handout checklist (tick off in WORKPLAN.md as you go):
# [ ] Graph of each variable separately
# [ ] Descriptive statistics of both variables
# [ ] Scatterplot
# [ ] Correlation (cor)
# [ ] Regression with inference (lm, summary, confint) and assumption checks (residual plot, normal Q-Q plot)
