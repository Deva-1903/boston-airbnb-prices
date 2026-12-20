# 04_proportion_ci.R -- Owner: Kaushik Parthasarathy
# 95% CI for the proportion of listings requiring 30+ minimum nights
# Run from the repo's top folder. Uses data/listings_clean.csv (make it with R/00_get_data.R).
# Figures: figures/04_min_nights_bar.pdf
# Write-up goes in report/sections/03c_proportion_ci.tex

library(ggplot2)
listings <- read.csv("data/listings_clean.csv", stringsAsFactors = FALSE)

# Handout checklist:
# [x] Drop listings with missing minimum_nights (this analysis only)
# [x] Graph (bar chart)
# [x] Descriptive statistics: share of the sample requiring 30+ nights
# [x] 95% CI for the proportion, with assumption checks (successes and failures >= 10)

d <- listings[!is.na(listings$minimum_nights), ]
cat("Dropped (missing minimum_nights):", nrow(listings) - nrow(d), "\n")

# --- Descriptive statistics ----------------------------------------------
n <- nrow(d)
x <- sum(d$minimum_nights >= 30)
p_hat <- x / n
cat("n =", n, "| 30+ nights:", x, "| under 30:", n - x, "| p_hat =", round(p_hat, 4), "\n")
cat("Listings at exactly 29 nights:", sum(d$minimum_nights == 29), "\n")
cat("Share requiring 30+ nights by room type:\n")
print(round(tapply(d$minimum_nights >= 30, d$room_type, mean), 3))

# --- Graph ---------------------------------------------------------------
d$group <- cut(d$minimum_nights, breaks = c(0, 1, 6, 28, 29, Inf),
               labels = c("1", "2-6", "7-28", "29", "30+"))
print(table(d$group))
p_bar <- ggplot(d, aes(x = group, fill = group == "30+")) +
  geom_bar() +
  scale_fill_manual(values = c("grey60", "steelblue"), guide = "none") +
  labs(x = "Minimum nights", y = "Number of listings") +
  theme_bw(base_size = 8)
ggsave("figures/04_min_nights_bar.pdf", p_bar, width = 2.2, height = 1.7)

# --- 95% CI: p_hat +/- z * sqrt(p_hat (1 - p_hat) / n) --------------------
margin <- qnorm(0.975) * sqrt(p_hat * (1 - p_hat) / n)
cat("95% CI:", round(p_hat - margin, 4), "to", round(p_hat + margin, 4), "\n")
