# 00_get_data.R -- Owner: Deva Anand
# Makes data/listings_clean.csv, which every analysis script uses.
# Run from the repo's top folder:  Rscript R/00_get_data.R

raw_url  <- "https://data.insideairbnb.com/united-states/ma/boston/2026-09-19/data/listings.csv.gz"
raw_file <- "data/listings_raw_2026-09-19.csv.gz"
out_file <- "data/listings_clean.csv"

dir.create("data", showWarnings = FALSE)
dir.create("figures", showWarnings = FALSE)

# The raw file is committed to the repo. Download only if it's missing
# (Inside Airbnb removes older snapshots from its site over time).
if (!file.exists(raw_file)) {
  download.file(raw_url, raw_file, mode = "wb")
}

raw <- read.csv(gzfile(raw_file), stringsAsFactors = FALSE)
cat("Raw listings:", nrow(raw), "\n")

keep <- c("id", "host_id", "host_is_superhost", "neighbourhood_cleansed",
          "room_type", "accommodates", "price", "minimum_nights",
          "number_of_reviews", "review_scores_rating",
          "calculated_host_listings_count")
listings <- raw[, keep]
names(listings)[names(listings) == "neighbourhood_cleansed"] <- "neighborhood"

# Price is stored as text like "$1,234.00": strip "$" and "," and convert
listings$price <- as.numeric(gsub("[$,]", "", listings$price))

# Superhost: "t"/"f" -> "Yes"/"No"
listings$superhost <- ifelse(listings$host_is_superhost == "t", "Yes", "No")
listings$host_is_superhost <- NULL

# --- Shared cleaning rules (see WORKPLAN.md) ---
n_no_price <- sum(is.na(listings$price))
listings <- listings[!is.na(listings$price), ]
n_over_1000 <- sum(listings$price > 1000)
listings <- listings[listings$price <= 1000, ]

cat("Dropped (no price):     ", n_no_price, "\n")
cat("Dropped (over $1,000):  ", n_over_1000, "\n")
cat("Clean listings:         ", nrow(listings), "\n")

write.csv(listings, out_file, row.names = FALSE)
cat("Wrote", out_file, "\n")
