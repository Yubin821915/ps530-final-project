# PS 530 Final Project: Replication and Matching Extension

This repository contains the R scripts and supporting materials for my final project in PS 530. The project examines the relationship between border hardening and torture by border and immigration officials, building on Pauselli and Simmons (2026).

The project consists of two separate analyses: (1) a replication of selected analyses from the original study and (2) an independent matching extension.

## Repository Contents

- `replication.R`: Replicates selected ordinary least squares (OLS) models from Table 2 and instrumental variables (IV) models from Table 3 of Pauselli and Simmons (2026).
- `matching_extension.R`: Conducts outcome comparisons and post-matching analyses using saved Mahalanobis distance matching results.
- `matching_results.rds`: Contains the saved matching objects used by `matching_extension.R`.
- `README.md`: Provides an overview of the project and instructions for running the analyses.

**Note on the replication data:** The dataset `master_df.rds`, which is required to run `replication.R`, is not included in this repository. Users must obtain this file from the original authors' replication package and place it in the same working directory as `replication.R`.

## Requirements

The analyses were conducted using R. The following packages are required:

- `fixest`
- `modelsummary`
- `dplyr`
- `tidyr`
- `ggplot2`
- `knitr`
- `sandwich`
- `lmtest`

Install any packages that are not already available in your R environment using:

```r
install.packages(c(
  "fixest",
  "modelsummary",
  "dplyr",
  "tidyr",
  "ggplot2",
  "knitr",
  "sandwich",
  "lmtest"
))
```

## How to Run the Analyses

### 1. Replication Analysis

First, obtain `master_df.rds` from the original authors' replication package. Place `master_df.rds` and `replication.R` in the same working directory.

Then, run the following command in R:

```r
source("replication.R")
```

The script estimates the selected OLS and IV models and produces HTML regression tables.

### 2. Matching Extension

The matching extension uses the saved matching objects provided in `matching_results.rds`. Place `matching_results.rds` and `matching_extension.R` in the same working directory.

Then, run:

```r
source("matching_extension.R")
```

The script reports the matched sample size, assesses covariate balance before and after matching, compares outcomes between matched units, and conducts paired t-tests and cluster-robust inference. It also exports the covariate balance and outcome comparison tables as CSV files.

**Scope of the matching script:** `matching_extension.R` uses matching objects saved from the original analysis session. It does not independently reconstruct the initial risk sets or rerun the matching algorithm from the raw dataset.

## Research Design

The project presents two analytically separate components:

1. **Replication:** Reproduces selected OLS and IV analyses from Pauselli and Simmons (2026), following the original study's research design.
2. **Matching extension:** Conducts an independent Mahalanobis distance matching analysis to compare matched units.

The matching extension is separate from the original IV analysis and does not combine matching with the original instrumental variables design.

## Reference

Pauselli, G., and B. A. Simmons. 2026. "From Barriers to Abuse: Border Hardening and Torture." *International Organization* 80(2): 324–358.
