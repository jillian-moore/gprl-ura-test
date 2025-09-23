# Replication Task 2 - Corrected to Match Original Table ----

# load packages ----
library(dplyr)
library(haven)
library(broom)
library(tidyr)
library(knitr)
library(stringr)
library(kableExtra)
library(estimatr)
library(car)

# load data ----
df <- read_dta("rep_pack/data/STYL_Final.dta")

# define treatments ----
round_st <- c(1, 2) 
round_lt <- c(5, 6) 
treatment_vars <- c("tpassigned", "cashassigned", "tpcashass")

# base covariates ----
base_covs <- c(
  "age_b", "livepartner_b", "mpartners_b", "hhunder15_b",
  "famseeoften_b", "muslim_b", "school_b", "literacy_b", 
  "mathscore_b", "health_resc_b", "disabled_b", "depression_b", 
  "distress_b", "warexper_b", "profitsump99avg7d_b", 
  "wealth_indexstd_b", "homeless_b", "savstockp99_b", 
  "drugssellever_b", "steals_b", "disputes_all_b", 
  "asbhostil_b", "conscientious_b", "neurotic_b", "grit_b",
  "impulsive_b", "selfesteem_b", "cognitive_score_b", "ef_score_b"
)

# control group indicator
df$control <- as.numeric(!(df$tpassigned | df$cashassigned | df$tpcashass))

# outcome variables from .do files ----
outcomes <- c(
  "fam_asb",           # Antisocial behaviors composite
  "drugssellever",     # Usually sells drugs  
  "stealnb",           # Number of thefts/robberies
  "disputes_all_z",    # Disputes and fights
  "carryweapon",       # Carries weapon
  "arrested",          # Arrested
  "asbhostilstd",      # Aggressive behaviors
  "domabuse_z"         # Domestic abuse
)

outcome_labels <- c(
  "Antisocial behaviors, z-score",
  "Usually sells drugs", 
  "# of thefts/robberies in past 2 weeks",
  "Disputes and fights in past 2 weeks, z-score", 
  "Carries a weapon on body",
  "Arrested in past 2 weeks",
  "Aggressive behaviors, z-score",
  "Verbal/physical abuse of partner, z-score"
)

# fxn to run regression for one outcome ----
run_regression <- function(outcome_var, timeframe, df, treatment_vars, base_covs) {
  
  # select rounds based on timeframe
  if (timeframe == "st") {
    selected_rounds <- round_st
    suffix <- c("_st", "_stav", "_e")  # Try different suffixes for short-term
  } else {
    selected_rounds <- round_lt  
    suffix <- c("_lt", "_ltav", "_e")  # Try different suffixes for long-term
  }
  
  # actual variable name with appropriate suffix
  actual_var <- NULL
  for (suf in suffix) {
    test_var <- paste0(outcome_var, suf)
    if (test_var %in% names(df)) {
      actual_var <- test_var
      break
    }
  }
  
  if (is.null(actual_var)) {
    # try without suffix?
    if (outcome_var %in% names(df)) {
      actual_var <- outcome_var
    } else {
      cat(sprintf("Could not find variable for %s in %s timeframe\n", outcome_var, timeframe))
      return(NULL)
    }
  }
  
  # filter data
  reg_data <- df %>% 
    filter(round %in% selected_rounds & unfound_wave == 0) %>%
    select(all_of(c(actual_var, treatment_vars, base_covs, "control", "strata"))) %>%
    filter(complete.cases(.))
  
  if (nrow(reg_data) < 50) {
    cat(sprintf("Insufficient data for %s %s: N = %d\n", outcome_var, timeframe, nrow(reg_data)))
    return(NULL)
  }
  
  # build formula
  available_base <- base_covs[base_covs %in% names(reg_data)]
  formula_str <- paste(actual_var, "~", 
                       paste(treatment_vars, collapse = " + "), "+", 
                       paste(available_base, collapse = " + "))
  
  # run regression with cluster-robust standard errors
  reg_model <- lm_robust(as.formula(formula_str), 
                         data = reg_data,
                         clusters = strata,
                         se_type = "CR2")
  
  # extract results
  results <- tidy(reg_model)
  
  # add control mean
  control_mean <- mean(reg_data[[actual_var]][reg_data$control == 1], na.rm = TRUE)
  
  # extract treatment coefficients
  tp_coef <- results[results$term == "tpassigned", ]
  ca_coef <- results[results$term == "cashassigned", ]
  bo_coef <- results[results$term == "tpcashass", ]
  
  # adjusted p-values using Bonferroni correction (# outcomes)
  n_outcomes <- length(outcomes)
  
  return(list(
    outcome = outcome_var,
    timeframe = timeframe,
    control_mean = control_mean,
    n_obs = nrow(reg_data),
    
    # therapy
    tp_coef = if(nrow(tp_coef) > 0) tp_coef$estimate else NA,
    tp_se = if(nrow(tp_coef) > 0) tp_coef$std.error else NA,
    tp_p_unadj = if(nrow(tp_coef) > 0) tp_coef$p.value else NA,
    tp_p_adj = if(nrow(tp_coef) > 0) min(1, tp_coef$p.value * n_outcomes) else NA,
    
    # cash
    ca_coef = if(nrow(ca_coef) > 0) ca_coef$estimate else NA,
    ca_se = if(nrow(ca_coef) > 0) ca_coef$std.error else NA,
    ca_p_unadj = if(nrow(ca_coef) > 0) ca_coef$p.value else NA,
    ca_p_adj = if(nrow(ca_coef) > 0) min(1, ca_coef$p.value * n_outcomes) else NA,
    
    # both
    bo_coef = if(nrow(bo_coef) > 0) bo_coef$estimate else NA,
    bo_se = if(nrow(bo_coef) > 0) bo_coef$std.error else NA,
    bo_p_unadj = if(nrow(bo_coef) > 0) bo_coef$p.value else NA,
    bo_p_adj = if(nrow(bo_coef) > 0) min(1, bo_coef$p.value * n_outcomes) else NA
  ))
}

# run all regressions ----
all_results <- list()

for (outcome in outcomes) {
  # short-term
  st_result <- run_regression(outcome, "st", df, treatment_vars, base_covs)
  if (!is.null(st_result)) {
    all_results[[paste0(outcome, "_st")]] <- st_result
  }
  
  # long-term  
  lt_result <- run_regression(outcome, "lt", df, treatment_vars, base_covs)
  if (!is.null(lt_result)) {
    all_results[[paste0(outcome, "_lt")]] <- lt_result
  }
}

# build table
table_rows <- list()

# panel A ----
table_rows[["panel_a"]] <- data.frame(
  Outcome = "Panel A. 2–5 week impacts",
  Control_mean = "", TP_ITT = "", TP_SE = "", TP_p_unadj = "", TP_p_adj = "",
  CA_ITT = "", CA_SE = "", CA_p_unadj = "", CA_p_adj = "",
  BO_ITT = "", BO_SE = "", BO_p_unadj = "", BO_p_adj = "",
  stringsAsFactors = FALSE
)

for (i in 1:length(outcomes)) {
  outcome <- outcomes[i]
  label <- outcome_labels[i]
  key <- paste0(outcome, "_st")
  
  if (key %in% names(all_results)) {
    res <- all_results[[key]]
    table_rows[[key]] <- data.frame(
      Outcome = paste0("  ", label),  # Indent outcome names
      Control_mean = sprintf("%.3f", res$control_mean),
      TP_ITT = sprintf("%.3f", res$tp_coef),
      TP_SE = paste0("[", sprintf("%.3f", res$tp_se), "]"),
      TP_p_unadj = sprintf("%.3f", res$tp_p_unadj),
      TP_p_adj = sprintf("%.3f", res$tp_p_adj),
      CA_ITT = sprintf("%.3f", res$ca_coef),
      CA_SE = paste0("[", sprintf("%.3f", res$ca_se), "]"),
      CA_p_unadj = sprintf("%.3f", res$ca_p_unadj),
      CA_p_adj = sprintf("%.3f", res$ca_p_adj),
      BO_ITT = sprintf("%.3f", res$bo_coef),
      BO_SE = paste0("[", sprintf("%.3f", res$bo_se), "]"),
      BO_p_unadj = sprintf("%.3f", res$bo_p_unadj),
      BO_p_adj = sprintf("%.3f", res$bo_p_adj),
      stringsAsFactors = FALSE
    )
  }
}

# panel B ----  
table_rows[["panel_b"]] <- data.frame(
  Outcome = "Panel B. 12–13 month impacts",
  Control_mean = "", TP_ITT = "", TP_SE = "", TP_p_unadj = "", TP_p_adj = "",
  CA_ITT = "", CA_SE = "", CA_p_unadj = "", CA_p_adj = "",
  BO_ITT = "", BO_SE = "", BO_p_unadj = "", BO_p_adj = "",
  stringsAsFactors = FALSE
)

for (i in 1:length(outcomes)) {
  outcome <- outcomes[i]
  label <- outcome_labels[i]
  key <- paste0(outcome, "_lt")
  
  if (key %in% names(all_results)) {
    res <- all_results[[key]]
    table_rows[[paste0(key, "_display")]] <- data.frame(
      Outcome = paste0("  ", label),  # Indent outcome names
      Control_mean = sprintf("%.3f", res$control_mean),
      TP_ITT = sprintf("%.3f", res$tp_coef),
      TP_SE = paste0("[", sprintf("%.3f", res$tp_se), "]"),
      TP_p_unadj = sprintf("%.3f", res$tp_p_unadj),
      TP_p_adj = sprintf("%.3f", res$tp_p_adj),
      CA_ITT = sprintf("%.3f", res$ca_coef),
      CA_SE = paste0("[", sprintf("%.3f", res$ca_se), "]"),
      CA_p_unadj = sprintf("%.3f", res$ca_p_unadj),
      CA_p_adj = sprintf("%.3f", res$ca_p_adj),
      BO_ITT = sprintf("%.3f", res$bo_coef),
      BO_SE = paste0("[", sprintf("%.3f", res$bo_se), "]"),
      BO_p_unadj = sprintf("%.3f", res$bo_p_unadj),
      BO_p_adj = sprintf("%.3f", res$bo_p_adj),
      stringsAsFactors = FALSE
    )
  }
}

# combine all rows ----
final_table <- bind_rows(table_rows)

# create formatted table ----
# update column names bc knitr won't cooperate
colnames(final_table) <- c(
  "Outcome",         # Outcome
  "Control",         # Control mean
  "ITT",             # TO_ITT
  "SE",              # TO_SE
  "Unadj.",          # TO_p_unadj
  "Adj.",            # TO_p_adj
  "ITT",             # CO_ITT
  "SE",              # CO_SE
  "Unadj.",          # CO_p_unadj
  "Adj.",            # CO_p_adj
  "ITT",             # B_ITT
  "SE",              # B_SE
  "Unadj.",          # B_p_unadj
  "Adj."             # B_p_adj
)

# define headers
top_header <- c(
  " " = 2,
  "Therapy only" = 4,
  "Cash only" = 4,
  "Both" = 4
)

bottom_header <- c(
  " " = 2,
  "ITT" = 1, "SE" = 1, "Unadj." = 1, "Adj." = 1,
  "ITT" = 1, "SE" = 1, "Unadj." = 1, "Adj." = 1,
  "ITT" = 1, "SE" = 1, "Unadj." = 1, "Adj." = 1
)

# render table
table2_kbl <- kbl(final_table,
                  booktabs = TRUE,
                  escape = FALSE,
                  caption = "Table 2 — Program Impacts on Antisocial Behaviors (ITT regression: N = 947)",
                  align = c("l", "c", rep("c", 12))
) %>%
  kable_styling(latex_options = c("hold_position", "striped"),
                font_size = 10,
                full_width = FALSE,
                position = "center") %>%
  add_header_above(top_header, bold = TRUE, line = TRUE) %>%
  add_header_above(bottom_header, bold = FALSE)

# print yay! ----
print(table2_kbl)

# export ----
kableExtra::save_kable(table2_kbl, "output/replication_table_2.html")