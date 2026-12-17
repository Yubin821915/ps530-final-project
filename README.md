# Replication and Matching Extension

This repository contains the R scripts and supporting files for the final project in PS 530.

The project examines the relationship between border hardening and torture by border and immigration officials, building on Pauselli and Simmons (2026).

## Repository Contents

- `replication.R`: Replication of selected OLS models from Table 2 and instrumental variables models from Table 3 of Pauselli and Simmons (2026).
- `matching_extension.R`: Independent Mahalanobis distance matching extension. This script loads the saved matching results and conducts outcome comparisons, covariate balance assessment, paired t-tests, and cluster-robust inference.
- `matching_results.rds`: Saved matching objects used by `matching_extension.R`.
- `master_df.rds`: Country-year dataset required to run `replication.R`.
- `README.md`: Instructions for running the analyses.

## Requirements

The analyses were conducted in R. The following packages are required:

- `fixest`
- `modelsummary`
- `dplyr`
- `tidyr`
- `ggplot2`
- `knitr`
- `sandwich`
- `lmtest`

Install any missing packages using `install.packages()`.

## How to Run

### 1. Replication Analysis

Place `master_df.rds` in the working directory containing `replication.R`.

Run:

```r
source("replication.R")
```

The script estimates selected OLS and IV models and produces HTML regression tables.

### 2. Matching Extension

Place `matching_results.rds` in the working directory containing `matching_extension.R`.

Run:

```r
source("matching_extension.R")
```

The script reports matched sample sizes, covariate balance, outcome comparisons, paired t-test results, and cluster-robust estimates. It also exports the matching balance and outcome summary tables as CSV files.

**Note:** The matching extension script uses saved matching objects from the original analysis session. It does not independently reconstruct the initial risk sets or rerun the matching algorithm from the raw dataset.

## Research Design

The project consists of two separate analyses:

1. Replication of the original OLS and instrumental variables analyses.
2. An independent Mahalanobis distance matching extension.

The matching extension is conducted separately from the original instrumental variables analysis.

## Reference

Pauselli, G., and B. A. Simmons. 2026. "From Barriers to Abuse: Border Hardening and Torture." *International Organization* 80(2): 324–358.