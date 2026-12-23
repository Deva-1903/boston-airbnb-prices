# 05_anova.R -- Owner: Romasha Guin
# One-way ANOVA: price across Dorchester, Downtown, Back Bay, Roxbury, South End
# Run from the repo's top folder. Uses data/listings_clean.csv (make it with R/00_get_data.R).
# Figures: figures/05_anova_boxplot.pdf, figures/05_anova_qq.pdf
# Write-up goes in report/sections/03d_anova.tex

library(ggplot2)
listings <- read.csv("data/listings_clean.csv", stringsAsFactors = FALSE)

# Handout checklist:
# [x] Keep only the 5 neighborhoods above
# [x] Side-by-side boxplots
# [x] Assumption checks (independence, normality within groups, largest SD / smallest SD < 2)
# [x] ANOVA F-test (aov, summary)
# [x] If significant: Tukey multiple comparisons (TukeyHSD), explained in dollars

# --- Keep the 5 neighborhoods chosen in the proposal ---------------------
hoods <- c("Dorchester", "Roxbury", "Back Bay", "South End", "Downtown")
five <- listings[listings$neighborhood %in% hoods, ]
five$neighborhood <- factor(five$neighborhood, levels = hoods)
cat("Listings in the 5 neighborhoods:", nrow(five), "\n\n")

# --- Descriptive statistics ----------------------------------------------
describe <- function(x) {
  round(c(n = length(x), mean = mean(x), median = median(x), sd = sd(x)), 2)
}
print(sapply(split(five$price, five$neighborhood), describe))

# --- Side-by-side boxplots -----------------------------------------------
p_box <- ggplot(five, aes(x = neighborhood, y = price)) +
  geom_boxplot(fill = "steelblue", outlier.size = 0.4) +
  labs(x = NULL, y = "Nightly price ($)") +
  theme_bw(base_size = 8)
ggsave("figures/05_anova_boxplot.pdf", p_box, width = 3.2, height = 1.9)

# --- Assumption checks ---------------------------------------------------
# Equal variance: largest SD / smallest SD should be below 2
sds <- tapply(five$price, five$neighborhood, sd)
cat("\nLargest SD / smallest SD =", round(max(sds) / min(sds), 2), "\n")

# Normality: Q-Q plot of price within each neighborhood
p_qq <- ggplot(five, aes(sample = price)) +
  stat_qq(alpha = 0.3, size = 0.3) +
  stat_qq_line(color = "red") +
  facet_wrap(~ neighborhood, nrow = 2) +
  labs(x = "Theoretical quantiles", y = "Nightly price ($)") +
  theme_bw(base_size = 7)
ggsave("figures/05_anova_qq.pdf", p_qq, width = 3.2, height = 1.9)

# Independence: how many listings share a host
host_n <- table(five$host_id)
cat("Hosts:", length(host_n), " Listings whose host has more than one of these listings:",
    sum(host_n[host_n > 1]), "of", nrow(five), "\n\n")

# --- ANOVA F-test --------------------------------------------------------
fit <- aov(price ~ neighborhood, data = five)
print(summary(fit))
ss <- summary(fit)[[1]][["Sum Sq"]]
cat("Share of price variation explained (R^2):", round(ss[1] / sum(ss), 3), "\n\n")

# --- Tukey multiple comparisons (differences in dollars) -----------------
print(TukeyHSD(fit, conf.level = 0.95), digits = 4)
