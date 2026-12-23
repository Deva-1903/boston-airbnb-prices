# 06_chisq.R -- Owner: Romasha Guin
# Chi-square: room type (entire home vs. private room) vs. Superhost
# Run from the repo's top folder. Uses data/listings_clean.csv (make it with R/00_get_data.R).
# Figures: figures/06_room_type_bar.pdf, 06_superhost_bar.pdf, 06_side_by_side.pdf
# Write-up goes in report/sections/03e_chisq.tex

library(ggplot2)
listings <- read.csv("data/listings_clean.csv", stringsAsFactors = FALSE)

# Handout checklist:
# [x] Keep only 'Entire home/apt' and 'Private room' (say why shared/hotel rooms are dropped)
# [x] Graph of each variable separately
# [x] Assumption check (all expected counts >= 5)
# [x] Chi-square test (chisq.test on the 2x2 table)
# [x] If related: explanation and side-by-side bar chart

# --- Keep the two main room types ----------------------------------------
cat("All room types:\n"); print(table(listings$room_type))
two <- listings[listings$room_type %in% c("Entire home/apt", "Private room"), ]
two$superhost <- factor(two$superhost, levels = c("Yes", "No"))
cat("\nListings kept:", nrow(two), "\n\n")

# --- Graph of each variable separately -----------------------------------
p_room <- ggplot(two, aes(x = room_type)) +
  geom_bar(fill = "steelblue") +
  labs(x = "Room type", y = "Number of listings") +
  theme_bw(base_size = 8)
ggsave("figures/06_room_type_bar.pdf", p_room, width = 2.2, height = 1.7)

p_super <- ggplot(two, aes(x = superhost)) +
  geom_bar(fill = "steelblue") +
  labs(x = "Superhost", y = "Number of listings") +
  theme_bw(base_size = 8)
ggsave("figures/06_superhost_bar.pdf", p_super, width = 2.2, height = 1.7)

# --- Two-way table -------------------------------------------------------
tab <- table(two$room_type, two$superhost)
cat("Counts (columns: Superhost):\n"); print(addmargins(tab))
cat("\nPercent within each room type:\n")
print(round(100 * prop.table(tab, 1), 1))

# --- Chi-square test (no continuity correction, as in the hand formula) ---
test <- chisq.test(tab, correct = FALSE)
cat("\nExpected counts (all should be at least 5):\n"); print(round(test$expected, 1))
print(test)

# --- Side-by-side bar chart ----------------------------------------------
pct <- as.data.frame(100 * prop.table(tab, 1))
names(pct) <- c("room_type", "superhost", "percent")
p_side <- ggplot(pct, aes(x = room_type, y = percent, fill = superhost)) +
  geom_col(position = "dodge") +
  scale_fill_manual(values = c(Yes = "steelblue", No = "grey70")) +
  labs(x = "Room type", y = "% of listings", fill = "Superhost") +
  theme_bw(base_size = 8) +
  theme(legend.position = "top", legend.key.size = unit(0.25, "cm"),
        legend.margin = margin(0, 0, 0, 0))
ggsave("figures/06_side_by_side.pdf", p_side, width = 2.2, height = 1.7)
