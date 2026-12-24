# 02_regression.R -- Owner: Deva Anand
# Linear regression: price vs. accommodates (number of guests)
# Run from the repo's top folder. Uses data/listings_clean.csv (make it with R/00_get_data.R).
# Figures: figures/02_accommodates_bar.pdf, 02_scatter.pdf, 02_residuals.pdf, 02_qq.pdf
# Write-up goes in report/sections/03a_regression.tex

library(ggplot2)
listings <- read.csv("data/listings_clean.csv", stringsAsFactors = FALSE)

# Handout checklist:
# [x] Graph of each variable separately (price: figures/01_price_hist.pdf; accommodates: bar chart below)
# [x] Descriptive statistics of both variables
# [x] Scatterplot
# [x] Correlation (cor)
# [x] Regression with inference (lm, summary, confint) and assumption checks (residual plot, normal Q-Q plot)

# --- Descriptive statistics of both variables ----------------------------
describe <- function(x) {
  round(c(n = length(x), mean = mean(x), median = median(x), sd = sd(x),
          Q1 = unname(quantile(x, 0.25)), Q3 = unname(quantile(x, 0.75)),
          min = min(x), max = max(x)), 2)
}
cat("Price ($):\n");        print(describe(listings$price))
cat("\nAccommodates:\n");   print(describe(listings$accommodates))
cat("\nListings by number of guests:\n"); print(table(listings$accommodates))

# --- Graph of accommodates (price histogram is made in 01_descriptive.R) ---
p_acc <- ggplot(listings, aes(x = factor(accommodates))) +
  geom_bar(fill = "steelblue") +
  scale_x_discrete(breaks = c(1, 2, 4, 6, 8, 10, 12, 14, 16)) +
  labs(x = "Guests accommodated", y = "Number of listings") +
  theme_bw(base_size = 8)
ggsave("figures/02_accommodates_bar.pdf", p_acc, width = 2.2, height = 1.7)

# --- Correlation ---------------------------------------------------------
r <- cor(listings$accommodates, listings$price)
cat("\nCorrelation r =", round(r, 3), "\n")

# --- Regression ----------------------------------------------------------
fit <- lm(price ~ accommodates, data = listings)
print(summary(fit))
cat("95% confidence intervals:\n")
print(round(confint(fit, level = 0.95), 2))

# Mean price and a single listing's price for a 4-guest listing
new4 <- data.frame(accommodates = 4)
cat("\nPredicted price, 4 guests (95% CI for the mean):\n")
print(round(predict(fit, new4, interval = "confidence"), 2))
cat("Predicted price, 4 guests (95% prediction interval for one listing):\n")
print(round(predict(fit, new4, interval = "prediction"), 2))

# --- Scatterplot with fitted line ----------------------------------------
# Points are jittered sideways because accommodates is a whole number.
p_sc <- ggplot(listings, aes(x = accommodates, y = price)) +
  geom_jitter(width = 0.25, height = 0, alpha = 0.25, size = 0.4) +
  geom_smooth(method = "lm", formula = y ~ x, se = TRUE, color = "red", linewidth = 0.7) +
  labs(x = "Guests accommodated", y = "Nightly price ($)") +
  theme_bw(base_size = 8)
ggsave("figures/02_scatter.pdf", p_sc, width = 2.2, height = 1.7)

# --- Assumption checks ---------------------------------------------------
diag_df <- data.frame(fitted = fitted(fit), resid = resid(fit))

p_res <- ggplot(diag_df, aes(x = fitted, y = resid)) +
  geom_jitter(width = 2, height = 0, alpha = 0.25, size = 0.4) +
  geom_hline(yintercept = 0, color = "red") +
  labs(x = "Fitted price ($)", y = "Residual ($)") +
  theme_bw(base_size = 8)
ggsave("figures/02_residuals.pdf", p_res, width = 2.2, height = 1.7)

p_qq <- ggplot(diag_df, aes(sample = resid)) +
  stat_qq(alpha = 0.3, size = 0.4) +
  stat_qq_line(color = "red") +
  labs(x = "Theoretical quantiles", y = "Residual quantiles ($)") +
  theme_bw(base_size = 8)
ggsave("figures/02_qq.pdf", p_qq, width = 2.2, height = 1.7)

# Spread of residuals by group size: does the spread grow with the fit?
cat("\nResidual SD by guests accommodated (groups with 30+ listings):\n")
grp <- table(listings$accommodates)
keep <- as.numeric(names(grp[grp >= 30]))
print(round(tapply(diag_df$resid, listings$accommodates, sd)[as.character(keep)], 1))

# Linearity: mean price vs. the line's prediction at each number of guests
cat("\nMean price and fitted price by guests accommodated:\n")
print(round(cbind(mean_price = tapply(listings$price, listings$accommodates, mean),
                  fitted     = tapply(diag_df$fitted, listings$accommodates, mean)), 1))
big <- listings$accommodates >= 10
cat("10+ guests: n =", sum(big), " mean residual =", round(mean(diag_df$resid[big]), 1), "\n")
