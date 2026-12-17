############################################################
# replication.R
# Replication of selected OLS and IV models from
# Pauselli and Simmons (2026), "From Barriers to Abuse:
# Border Hardening and Torture"
#
# This script reproduces the selected models reported in
# Tables 2 and 3 of the final project.
############################################################


# 1. Load required packages --------------------------------

library(fixest)
library(modelsummary)


# 2. Load replication data ---------------------------------

# Place master_df.rds in the same working directory
# as this script, or set the working directory first.

df <- readRDS("master_df.rds")


# 3. OLS models: selected models from Table 2 ---------------

# Model 1: Baseline model
m1 <- feols(
  log(amelia_fit + 1) ~ wall_const |
    ccode + year,
  data = df,
  cluster = "ccode"
)

# Model 4: Wall construction x anxiety rhetoric
m4 <- feols(
  log(amelia_fit + 1) ~
    wall_const * mean_anxiety +
    ideology + torture_vdem + liberal_democracy +
    wall_reporting + log(population) |
    ccode + year,
  data = df,
  cluster = "ccode"
)

# Model 5: Wall construction x anger rhetoric
m5 <- feols(
  log(amelia_fit + 1) ~
    wall_const * mean_anger +
    ideology + torture_vdem + liberal_democracy +
    wall_reporting + log(population) |
    ccode + year,
  data = df,
  cluster = "ccode"
)

# Model 9: Anxiety interaction with additional covariates
m9 <- feols(
  log(amelia_fit + 1) ~
    wall_const * mean_anxiety +
    log(migration_intpl + 1) +
    log(refugees + 1) +
    civil_war + log(fatalities + 1) +
    ideology + torture_vdem + liberal_democracy +
    wall_reporting + log(population) |
    ccode + year,
  data = df,
  cluster = "ccode"
)

# Model 10: Anger interaction with additional covariates
m10 <- feols(
  log(amelia_fit + 1) ~
    wall_const * mean_anger +
    log(migration_intpl + 1) +
    log(refugees + 1) +
    civil_war + log(fatalities + 1) +
    ideology + torture_vdem + liberal_democracy +
    wall_reporting + log(population) |
    ccode + year,
  data = df,
  cluster = "ccode"
)


# 4. Display selected OLS results ---------------------------

ols_models <- list(
  "Model 1" = m1,
  "Model 4" = m4,
  "Model 5" = m5,
  "Model 9" = m9,
  "Model 10" = m10
)

modelsummary(
  ols_models,
  stars = TRUE,
  vcov = "robust",
  output = "replication_OLS.html",
  notes = "Country and year fixed effects included. Standard errors clustered by country."
)


# 5. IV models: selected models from Table 3 -----------------

# The instrument is the log of nonfinancial infrastructure
# investment, shifted by a constant to avoid taking the
# logarithm of zero or negative values.

invt_min_1 <- abs(min(na.omit(df$nonfinancial))) + 1


# Model 1: Baseline IV model
iv1 <- feols(
  log(amelia_fit + 1) ~ 1 |
    ccode + year |
    wall_const ~ log(nonfinancial + invt_min_1),
  data = df,
  cluster = "ccode"
)


# Model 4: IV model including migration
iv4 <- feols(
  log(amelia_fit + 1) ~
    log(migration_intpl + 1) +
    ideology + torture_vdem + liberal_democracy +
    wall_reporting + log(population) |
    ccode + year |
    wall_const ~ log(nonfinancial + invt_min_1),
  data = df,
  cluster = "ccode"
)


# Model 7: IV model with additional covariates
iv7 <- feols(
  log(amelia_fit + 1) ~
    mean_anxiety +
    log(refugees + 1) +
    log(migration_intpl + 1) +
    civil_war + log(fatalities + 1) +
    ideology + torture_vdem + liberal_democracy +
    wall_reporting + log(population) |
    ccode + year |
    wall_const ~ log(nonfinancial + invt_min_1),
  data = df,
  cluster = "ccode"
)


# 6. Display selected IV results ----------------------------

iv_models <- list(
  "Model 1" = iv1,
  "Model 4" = iv4,
  "Model 7" = iv7
)

modelsummary(
  iv_models,
  stars = TRUE,
  vcov = "robust",
  output = "replication_IV.html",
  notes = "Country and year fixed effects included. Standard errors clustered by country."
)


# 7. Display model summaries --------------------------------

etable(m1, m4, m5, m9, m10)
etable(iv1, iv4, iv7)

############################################################
# End of replication.R
############################################################