# 01_descriptive.R -- Owner: Deva Anand
# Descriptive plots and summary statistics for the Data section
# Run from the repo's top folder. Uses data/listings_clean.csv (make it with R/00_get_data.R).
# Figures: figures/01_price_hist.pdf, figures/01_room_type.pdf
# (The Data figure also shows figures/02_accommodates_bar.pdf, made in 02_regression.R.)
# Write-up goes in report/sections/02_data.tex

library(ggplot2)
listings <- read.csv("data/listings_clean.csv", stringsAsFactors = FALSE)

# Handout checklist:
# [x] Histogram of price, with summary statistics (mean, median, SD, IQR)
# [x] Bar chart of room type; counts of Superhost / not
# [x] Number of listings per neighborhood (top 5 used in the ANOVA)

cat("Listings after cleaning:", nrow(listings), "\n\n")

# --- Price ---------------------------------------------------------------
price <- listings$price
price_stats <- c(n      = length(price),
                 mean   = mean(price),
                 median = median(price),
                 sd     = sd(price),
                 Q1     = unname(quantile(price, 0.25)),
                 Q3     = unname(quantile(price, 0.75)),
                 IQR    = IQR(price),
                 min    = min(price),
                 max    = max(price))
cat("Nightly price ($):\n")
print(round(price_stats, 1))

p_hist <- ggplot(listings, aes(x = price)) +
  geom_histogram(binwidth = 25, boundary = 0, fill = "steelblue", color = "white") +
  labs(x = "Nightly price ($)", y = "Number of listings") +
  theme_bw(base_size = 8)
ggsave("figures/01_price_hist.pdf", p_hist, width = 2.2, height = 1.7)

# --- Room type -----------------------------------------------------------
cat("\nRoom type:\n")
room_tab <- table(listings$room_type)
print(room_tab)
print(round(100 * prop.table(room_tab), 1))

room_df <- as.data.frame(room_tab)
names(room_df) <- c("room_type", "n")
room_df$room_type <- factor(room_df$room_type,
                            levels = room_df$room_type[order(-room_df$n)])
p_room <- ggplot(room_df, aes(x = room_type, y = n)) +
  geom_col(fill = "steelblue") +
  geom_text(aes(label = n), vjust = -0.3, size = 2.4) +
  scale_y_continuous(expand = expansion(mult = c(0, 0.12))) +
  scale_x_discrete(labels = function(x) sub(" ", "\n", x)) +
  labs(x = "Room type", y = "Number of listings") +
  theme_bw(base_size = 8)
ggsave("figures/01_room_type.pdf", p_room, width = 2.2, height = 1.7)

# --- Superhost -----------------------------------------------------------
cat("\nSuperhost:\n")
print(table(listings$superhost))
print(round(100 * prop.table(table(listings$superhost)), 1))

# --- Neighborhoods -------------------------------------------------------
# The ANOVA neighborhoods were fixed in the proposal as the five largest in the
# full snapshot (before cleaning). After cleaning, Brighton (224) edges past
# South End (213), but we keep the proposal's five.
nb <- sort(table(listings$neighborhood), decreasing = TRUE)
cat("\nNumber of neighborhoods:", length(nb), "\n")
cat("Largest neighborhoods after cleaning:\n")
print(head(nb, 6))
anova_nb <- c("Dorchester", "Downtown", "Back Bay", "Roxbury", "South End")
cat("ANOVA neighborhoods (from the proposal):\n")
print(nb[anova_nb])
cat("Share of listings in these five:",
    round(100 * sum(nb[anova_nb]) / nrow(listings), 1), "%\n")

# --- Hosts with many listings (independence concern) --------------------
host_n <- table(listings$host_id)
cat("\nDistinct hosts:", length(host_n),
    "| largest host has", max(host_n), "listings",
    "| top 10 hosts hold", round(100 * sum(sort(host_n, decreasing = TRUE)[1:10]) / nrow(listings), 1),
    "% of listings\n")
