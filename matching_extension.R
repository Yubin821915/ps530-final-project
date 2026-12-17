
############################################################
# matching_extension.R
# Independent Mahalanobis Matching Extension
# Pauselli and Simmons (2026)
############################################################

# 1. Load packages
library(dplyr)
library(tidyr)
library(ggplot2)
library(knitr)
library(sandwich)
library(lmtest)

# 2. Load saved matching results
matching_results <- readRDS("matching_results.rds")

matched_pairs <- matching_results$matched_pairs
matched_by_year <- matching_results$matched_by_year
matched_outcomes <- matching_results$matched_outcomes
paired_outcomes <- matching_results$paired_outcomes
smd_before <- matching_results$smd_before
smd_after <- matching_results$smd_after

# 3. Number of matched pairs and observations
cat("Number of matched pairs:", nrow(paired_outcomes), "\n")
cat("Number of matched observations:", nrow(matched_outcomes), "\n")

# 4. Covariate balance before and after matching
smd_table <- data.frame(
  Covariate = c(
    "Log GDP per capita",
    "Log population",
    "Liberal democracy",
    "Civil war",
    "Fatalities"
  ),
  Before_matching = as.numeric(smd_before),
  After_matching = as.numeric(smd_after)
)

smd_table$Absolute_SMD_after_matching <-
  abs(smd_table$After_matching)

print(smd_table)

# 5. Compare outcomes between treated and control countries
outcome_summary <- matched_outcomes %>%
  group_by(treated) %>%
  summarise(
    N = n(),
    Mean = mean(amelia_log, na.rm = TRUE),
    SD = sd(amelia_log, na.rm = TRUE),
    .groups = "drop"
  )

print(outcome_summary)

# 6. Calculate paired outcome differences
print(summary(paired_outcomes$difference))

# 7. Paired t-test
paired_test <- t.test(paired_outcomes$difference)
print(paired_test)

# 8. Cluster-robust standard errors
paired_long <- matched_outcomes %>%
  mutate(
    pair_id = paste(event_year, matched_set, sep = "_"),
    ccode = as.numeric(sub("^[TC]_", "", unit_id))
  )

model_cluster <- lm(
  amelia_log ~ treated + factor(pair_id),
  data = paired_long
)

vcov_cluster <- sandwich::vcovCL(
  model_cluster,
  cluster = paired_long$ccode,
  type = "HC1"
)

cluster_results <- lmtest::coeftest(
  model_cluster,
  vcov. = vcov_cluster
)

print(cluster_results)

# 9. Save output tables
write.csv(
  smd_table,
  "matching_balance.csv",
  row.names = FALSE
)

write.csv(
  outcome_summary,
  "matching_outcomes.csv",
  row.names = FALSE
)
