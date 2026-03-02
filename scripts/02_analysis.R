############################################
# Harbor Seal Capstone – Analysis Script
# Beck Ringate
# Reproducible statistical analysis
############################################

# Clear environment
rm(list = ls())

# -----------------------------
# Load Required Packages
# -----------------------------
library(dplyr)
library(ggplot2)
library(lubridate)

# -----------------------------
# Load Data
# -----------------------------

sightings <- read.csv("data/simulated/harbor_seal_simulated.csv")

# Convert date back to Date format
sightings$date <- as.Date(sightings$date)

# -----------------------------
# Create Output Folders
# -----------------------------

dir.create("outputs/figures", recursive = TRUE, showWarnings = FALSE)
dir.create("outputs/data", recursive = TRUE, showWarnings = FALSE)

# -----------------------------
# Seasonal Summary (SPUE)
# -----------------------------

season_summary <- sightings %>%
  group_by(season) %>%
  summarise(
    total_seals = sum(seal_count),
    mean_count = mean(seal_count),
    n_sightings = n()
  )

# Save seasonal summary
write.csv(
  season_summary,
  "outputs/data/season_summary.csv",
  row.names = FALSE
)

# -----------------------------
# Bar Plot – Seasonal Abundance
# -----------------------------

season_plot <- ggplot(season_summary, 
                      aes(x = season, 
                          y = total_seals, 
                          fill = season)) +
  geom_bar(stat = "identity") +
  labs(
    title = "Total Harbor Seal Counts by Season",
    x = "Season",
    y = "Total Seals Observed"
  ) +
  theme_minimal()

# Save figure
ggsave(
  filename = "outputs/figures/season_barplot.png",
  plot = season_plot,
  width = 7,
  height = 6
)

# -----------------------------
# Grid Analysis (A–D)
# -----------------------------

grid_summary <- sightings %>%
  group_by(grid) %>%
  summarise(
    total_seals = sum(seal_count),
    mean_count = mean(seal_count),
    n_sightings = n()
  )

write.csv(
  grid_summary,
  "outputs/data/grid_summary.csv",
  row.names = FALSE
)

# -----------------------------
# GLM – Poisson Model
# -----------------------------

model <- glm(
  seal_count ~ season + year,
  family = "poisson",
  data = sightings
)

# Save model summary to text file
capture.output(
  summary(model),
  file = "outputs/data/glm_summary.txt"
)

# -----------------------------
# Print key outputs to console
# -----------------------------

cat("Analysis complete.\n")
cat("Files saved to outputs/ directory.\n")
# -----------------------------
# Heatmap Density Plot
# -----------------------------

heatmap_plot <- ggplot(sightings, aes(x = longitude, y = latitude)) +
  stat_density_2d(aes(fill = ..level..), geom = "polygon") +
  scale_fill_viridis_c() +
  labs(
    title = "Harbor Seal Density Distribution",
    x = "Longitude",
    y = "Latitude"
  ) +
  theme_minimal()

ggsave(
  filename = "outputs/figures/heatmap_density.png",
  plot = heatmap_plot,
  width = 7,
  height = 6
)
