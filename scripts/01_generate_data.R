rm(list = ls())
set.seed(42)
############################################
# Harbor Seal Capstone – Simulated Dataset
# Beck Ringate
# Reproducible data generation script
############################################

# Clear environment
rm(list = ls())

# Set seed for reproducibility
set.seed(42)

# -----------------------------
# Load Required Packages
# -----------------------------
library(dplyr)
library(lubridate)

# -----------------------------
# Study Parameters
# -----------------------------

# Date range (Jan 1 2020 – Dec 31 2024)
start_date <- as.Date("2020-01-01")
end_date   <- as.Date("2024-12-31")

dates <- seq.Date(start_date, end_date, by = "day")

# Total sightings (slightly exaggerated for modeling)
n_sightings <- 15000

# -----------------------------
# Generate Random Sightings
# -----------------------------

sightings <- data.frame(
  date = sample(dates, n_sightings, replace = TRUE),
  grid = sample(c("A","B","C","D"), n_sightings, replace = TRUE,
                prob = c(0.35, 0.30, 0.20, 0.15)),
  seal_count = rpois(n_sightings, lambda = 3)
)

# -----------------------------
# Add Seasonal & Year Columns
# -----------------------------

sightings <- sightings %>%
  mutate(
    year = year(date),
    month = month(date),
    season = case_when(
      month %in% c(12,1,2)  ~ "Winter",
      month %in% c(3,4,5)   ~ "Spring",
      month %in% c(6,7,8)   ~ "Summer",
      month %in% c(9,10,11) ~ "Fall"
    )
  )

# -----------------------------
# Add Spatial Coordinates
# (Approximate Burrows Pass region)
# -----------------------------

sightings$latitude  <- runif(n_sightings, 48.48, 48.52)
sightings$longitude <- runif(n_sightings, -122.70, -122.62)

# -----------------------------
# Adjust Seal Counts by Season
# (Exaggerated ecological pattern)
# -----------------------------

sightings$seal_count <- sightings$seal_count +
  ifelse(sightings$season == "Summer", 3, 0) +
  ifelse(sightings$season == "Winter", -1, 0)

# Ensure no negative counts
sightings$seal_count[sightings$seal_count < 0] <- 0

# -----------------------------
# Save Dataset
# -----------------------------

# Create folder if needed
dir.create("data/simulated", recursive = TRUE, showWarnings = FALSE)

write.csv(
  sightings,
  "data/simulated/harbor_seal_simulated.csv",
  row.names = FALSE
)

cat("Simulated dataset successfully generated.\n")
