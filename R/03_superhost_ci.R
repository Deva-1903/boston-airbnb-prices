# 03_superhost_ci.R -- Owner: Kaushik Parthasarathy
# 95% CI for the difference in mean price, Superhost vs. not
# Run from the repo's top folder. Uses data/listings_clean.csv (make it with R/00_get_data.R).
# Figures: figures/03_superhost_boxplot.pdf
# Write-up goes in report/sections/03b_superhost_ci.tex

library(ggplot2)
listings <- read.csv("data/listings_clean.csv", stringsAsFactors = FALSE)
# "Yes" first, so the difference reads Superhost minus non-Superhost
listings$superhost <- factor(listings$superhost, levels = c("Yes", "No"))

# Handout checklist:
# [x] Descriptive statistics for both groups
# [x] Graphs (side-by-side boxplots)
# [x] 95% CI for the difference in means (t.test), with assumption checks

# --- Descriptive statistics ----------------------------------------------
describe <- function(x) {
  round(c(n = length(x), mean = mean(x), median = median(x), sd = sd(x),
          Q1 = unname(quantile(x, 0.25)), Q3 = unname(quantile(x, 0.75)),
          min = min(x), max = max(x)), 2)
}
print(sapply(split(listings$price, listings$superhost), describe))

# --- Graph ---------------------------------------------------------------
p_box <- ggplot(listings, aes(x = superhost, y = price)) +
  geom_boxplot(fill = "steelblue", outlier.size = 0.4) +
  labs(x = "Superhost", y = "Nightly price ($)") +
  theme_bw(base_size = 8)
ggsave("figures/03_superhost_boxplot.pdf", p_box, width = 2.2, height = 1.7)

# --- 95% CI (Welch: does not assume equal variances) ----------------------
print(t.test(price ~ superhost, data = listings, conf.level = 0.95))

# --- Assumption checks ---------------------------------------------------
# Shape: sample skewness in each group
skew <- function(x) mean((x - mean(x))^3) / sd(x)^3
cat("Skewness by group:\n")
print(round(tapply(listings$price, listings$superhost, skew), 2))

# Independence: how many listings share a host
host_n <- table(listings$host_id)
cat("Listings whose host has more than one listing:",
    sum(host_n[host_n > 1]), "of", nrow(listings), "\n")

# --- Monthly-stay rates (data concern in the Conclusions) ---------------
# Some prices were quoted for a monthly stay; the raw file flags them.
raw <- read.csv(gzfile("data/listings_raw_2026-09-19.csv.gz"), stringsAsFactors = FALSE)
raw$price <- as.numeric(gsub("[$,]", "", raw$price))
raw <- raw[!is.na(raw$price) & raw$price <= 1000, ]
monthly <- grepl('"is_monthly_priced": true', raw$price_quote_raw, fixed = TRUE)
cat("Monthly-rate prices:", sum(monthly), "of", nrow(raw), "\n")
m <- tapply(raw$price[!monthly], raw$host_is_superhost[!monthly], mean)
cat("Superhost minus non-Superhost without them:", round(m[["t"]] - m[["f"]], 2), "\n")
