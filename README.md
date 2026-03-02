Harbor Seal Abundance & Spatial Use Analysis (Simulated Dataset)
Project Overview

This repository contains a reproducible ecological analysis pipeline modeled after a four-year harbor seal monitoring study conducted in Burrows Pass, Washington (2020–2024).

To protect partner data confidentiality, a simulated dataset was generated that reflects the structure, sampling intensity, and spatial characteristics of the original project (14,791 total sightings).

The goal of this repository is to demonstrate:

Reproducible data simulation

Spatial density visualization

Seasonal abundance analysis

Generalized linear modeling (GLM)

Interaction modeling

Overdispersion assessment

Structured output generation for reporting

This project is structured to reflect best practices in fisheries and marine ecology data workflows.

Study Design (Simulated)

Time frame: January 2020 – December 2024

Total sightings: 14,791

Each sighting recorded as an individual spatial point

Study area divided into four spatial grid regions (A–D)

Seasonal classification: Winter, Spring, Summer, Fall

Response variable: Seal count per sighting

Coordinates simulated within Burrows Pass spatial bounds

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

The dataset was programmatically generated to reflect:

Realistic seasonal abundance shifts

Interannual variation

Spatial clustering patterns

Poisson-distributed count data

All simulation steps are reproducible using:

source("scripts/01_data_simulation.R")

Statistical Analysis

Analysis includes:

Seasonal summary statistics

Spatial density heatmap (2D kernel density)

Poisson GLM:

seal_count ~ season + year

Interaction GLM:

seal_count ~ season * grid + year

Overdispersion check to evaluate model fit assumptions

All analysis can be reproduced using:

source("scripts/02_analysis.R")
Key Outputs

Seasonal abundance visualization

Spatial density heatmap

GLM parameter estimates

Interaction model comparison

Dispersion statistic

All outputs are automatically saved to the outputs/ directory.

Software & Packages

R (version ≥ 4.0)

dplyr

ggplot2

viridis

lubridate

readr

Applications

This project demonstrates skills relevant to:

Marine mammal spatial ecology

Fisheries stock assessment support

Habitat usage modeling

Abundance estimation workflows

Quantitative ecological analysis

Reproducible research practices

Author

Beckham Ringate
M.P.S. Marine Biology
Special interests: Marine mammal ecology, spatial analysis, quantitative fisheries science
