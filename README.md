Harbor Seal Abundance & Spatial Use Analysis

(Simulated Ecological Dataset – 2020–2024)

Project Overview

This repository contains a fully reproducible ecological analysis pipeline modeled after a four-year harbor seal monitoring study conducted in Burrows Pass, Washington.

To maintain data confidentiality, a simulated dataset was generated that mirrors the structure, scale, and spatial distribution of the original study (14,791 sightings).

This repository demonstrates:

Reproducible data simulation workflows

Spatial density visualization (kernel heatmaps)

Seasonal abundance comparisons

Generalized Linear Modeling (GLM)

Interaction modeling (season × grid)

Overdispersion assessment

Structured output generation for reporting

Git-based version control and reproducible project structure

This project is organized to reflect professional fisheries and marine ecology data workflows.

Study Design (Simulated)

Time Frame: January 2020 – December 2024

Total Sightings: 14,791

Spatial Structure: Four grid regions (A–D)

Seasonal Classification: Winter, Spring, Summer, Fall

Response Variable: Seal count per sighting

Data Type: Poisson-distributed count data

Spatial Extent: Simulated coordinates within Burrows Pass

Each sighting is represented as an individual spatial observation.

Repository Structure
project/
│
├── data/
│   └── simulated/
│       └── seal_sightings_simulated.csv
│
├── scripts/
│   ├── 01_data_simulation.R
│   └── 02_analysis.R
│
├── outputs/
│   ├── figures/
│   │   ├── heatmap_density.png
│   │   └── season_barplot.png
│   │
│   └── data/
│       ├── season_summary.csv
│       ├── glm_summary.txt
│       ├── glm_interaction_summary.txt
│       └── dispersion_check.csv
│
└── README.md
Methods
Data Simulation

The simulated dataset was programmatically generated to reflect:

Realistic seasonal abundance shifts

Interannual variability

Spatial clustering across grid regions

Count-based ecological data structure

To reproduce:

source("scripts/01_data_simulation.R")
Statistical Analysis

The analytical workflow includes:

Seasonal summary statistics

Spatial kernel density heatmap

Poisson GLM:
seal_count ~ season + year

Interaction GLM:
seal_count ~ season * grid + year

Overdispersion check

To reproduce:

source("scripts/02_analysis.R")

All outputs are automatically saved to the outputs/ directory.

Key Findings (Simulated Data)

Significant seasonal differences in seal counts

Highest modeled abundance observed during summer

Small but statistically significant positive interannual trend

Spatial clustering patterns evident across grid regions

Slight overdispersion detected (dispersion statistic ≈ 1.13), though within acceptable range for Poisson assumptions

Software & Packages

R (≥ 4.0)

dplyr

ggplot2

viridis

lubridate

readr

Applications

This project demonstrates skills applicable to:

Marine mammal spatial ecology

Fisheries stock assessment support

Habitat usage modeling

Abundance estimation workflows

Quantitative ecological analysis

Reproducible research practices

Author

Beckham Ringate, M.P.S. – Marine Biology
Interests: Marine mammal ecology, spatial analysis, quantitative fisheries science
