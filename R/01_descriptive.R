# 01_descriptive.R -- Owner: Deva Anand
# Descriptive plots and summary statistics for the Data section
# Run from the repo's top folder. Uses data/listings_clean.csv (make it with R/00_get_data.R).
# Save figures to figures/ as PDF, named with this script's number, e.g. figures/01_name.pdf
# Write-up goes in report/sections/02_data.tex

library(ggplot2)
listings <- read.csv("data/listings_clean.csv", stringsAsFactors = FALSE)

# Handout checklist (tick off in WORKPLAN.md as you go):
# [ ] Histogram of price, with summary statistics (mean, median, SD, IQR)
# [ ] Bar chart of room type; counts of Superhost / not
# [ ] Number of listings per neighborhood (top 5 used in the ANOVA)
