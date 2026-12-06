# 06_chisq.R -- Owner: Romasha Guin
# Chi-square: room type (entire home vs. private room) vs. Superhost
# Run from the repo's top folder. Uses data/listings_clean.csv (make it with R/00_get_data.R).
# Save figures to figures/ as PDF, named with this script's number, e.g. figures/06_name.pdf
# Write-up goes in report/sections/03e_chisq.tex

library(ggplot2)
listings <- read.csv("data/listings_clean.csv", stringsAsFactors = FALSE)

# Handout checklist (tick off in WORKPLAN.md as you go):
# [ ] Keep only 'Entire home/apt' and 'Private room' (say why shared/hotel rooms are dropped)
# [ ] Graph of each variable separately
# [ ] Assumption check (all expected counts >= 5)
# [ ] Chi-square test (chisq.test on the 2x2 table)
# [ ] If related: explanation and side-by-side bar chart
