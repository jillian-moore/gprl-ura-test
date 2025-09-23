# Replication Task 1 ----

# libraries ----
library(dplyr)
library(haven)
library(estimatr)
library(broom)
library(kableExtra)
library(car) # for linearHypothesis

# load data ----
data <- read_dta("rep_pack/data/STYL_Final.dta")

# only examine baseline data, like in the AER.do file
baseline_data <- data[data$round == 1, ]

# map var names to the human explanations from the PDF
baseline_vars_mapping <- list(
  "age_b" = "Age",
  "livepartner_b" = "Married or partnered", 
  "hhunder15_b" = "Number of children <15 in household",
  "school_b" = "Years of schooling",
  "disabled_b" = "Has any disabilities",
  "faction_b" = "Ex-combatant",
  "profitsump99avg7d_b" = "Weekly cash earnings (US$)",
  "homeless_b" = "Currently sleeping on street", 
  "savstockp99_b" = "Savings stock (US$)",
  "illicit7da_zero_b" = "Hours/week, illicit activities",
  "agricul7da_zero_b" = "Hrs/week, agriculture",
  "nonagwage7da_zero_b" = "Hrs/week, low-skill wage labor",
  "allbiz7da_zero_b" = "Hrs/week, in low-skill business", 
  "nonaghigh7da_zero_b" = "Hrs/week, high-skill work",
  "drugssellever_b" = "Sells drugs",
  "grassdailyuser_b" = "Uses marijuana daily",
  "harddrugsdailyuser_b" = "Uses hard drugs daily",
  "stealnb_nonviol_b" = "Committed theft, past 2 weeks"
)

baseline_vars <- names(baseline_vars_mapping)
available_vars <- baseline_vars[baseline_vars %in% names(baseline_data)]

# create table 1 following stata method exactly ----
create_table1_stata_method <- function(data, vars, var_labels, cluster_var = "strata") {
  table_list <- list()
  
  for (v in vars) {
    if (!v %in% names(data)) next
    
    # sum variable if round == 1
    var_data <- data[[v]]
    mean_val <- mean(var_data, na.rm = TRUE)
    
    # reg variable treatments if round == 1 with strata clusters
    model <- lm_robust(
      formula = as.formula(
        paste0(v, " ~ tpassigned + cashassigned + tpcashass + factor(cg_strata) + factor(tp_strata_alt)")
      ),
      data = data,
      clusters = data[[cluster_var]],
      se_type = "CR2"
    )
    
    # extract coefficients
    coef_summary <- summary(model)$coefficients
    
    # get individual coefficients and p-values
    tp_coeff <- ifelse("tpassigned" %in% rownames(coef_summary), 
                       round(coef_summary["tpassigned", "Estimate"], 2), NA)
    tp_p <- ifelse("tpassigned" %in% rownames(coef_summary), 
                   round(coef_summary["tpassigned", "Pr(>|t|)"], 2), NA)
    
    ca_coeff <- ifelse("cashassigned" %in% rownames(coef_summary), 
                       round(coef_summary["cashassigned", "Estimate"], 2), NA)
    ca_p <- ifelse("cashassigned" %in% rownames(coef_summary), 
                   round(coef_summary["cashassigned", "Pr(>|t|)"], 2), NA)
    
    bo_coeff <- ifelse("tpcashass" %in% rownames(coef_summary), 
                       round(coef_summary["tpcashass", "Estimate"], 2), NA)
    bo_p <- ifelse("tpcashass" %in% rownames(coef_summary), 
                   round(coef_summary["tpcashass", "Pr(>|t|)"], 2), NA)
    
    # joint F-test, still confused on this method
    treatment_vars <- c("tpassigned", "cashassigned", "tpcashass")
    available_treatments <- treatment_vars[treatment_vars %in% rownames(coef_summary)]
    
    joint_p <- if(length(available_treatments) > 1) {
      tryCatch({
        # wald test/test that all treatment effects are jointly zero
        vcov_mat <- vcov(model)
        coef_vec <- coef(model)[available_treatments]
        
        # create constraint matrix (all treatments = 0)
        R_matrix <- diag(length(available_treatments))
        colnames(R_matrix) <- available_treatments
        
        # wald test statistic
        wald_stat <- as.numeric(t(coef_vec) %*% solve(R_matrix %*% vcov_mat[available_treatments, available_treatments] %*% t(R_matrix)) %*% coef_vec)
        p_value <- 1 - pchisq(wald_stat, df = length(available_treatments))
        round(p_value, 2)
      }, error = function(e) {
        # fallback with R's linearHypothesis
        tryCatch({
          f_test <- linearHypothesis(model, available_treatments, test = "F")
          round(f_test$`Pr(>F)`[2], 2)
        }, error = function(e2) NA)
      })
    } else NA
    
    # build row
    table_list[[v]] <- data.frame(
      Variable = var_labels[[v]],
      Mean = round(mean_val, 2),
      TP_Coeff = ifelse(is.na(tp_coeff), "NA", sprintf("%.2f", tp_coeff)),
      TP_p = ifelse(is.na(tp_p), "NA", sprintf("%.2f", tp_p)),
      CA_Coeff = ifelse(is.na(ca_coeff), "NA", sprintf("%.2f", ca_coeff)),
      CA_p = ifelse(is.na(ca_p), "NA", sprintf("%.2f", ca_p)),
      BO_Coeff = ifelse(is.na(bo_coeff), "NA", sprintf("%.2f", bo_coeff)),
      BO_p = ifelse(is.na(bo_p), "NA", sprintf("%.2f", bo_p)),
      F_Test_P = ifelse(is.na(joint_p), "NA", sprintf("%.2f", joint_p)),
      stringsAsFactors = FALSE
    )
  }
  
  # combine all rows
  final_table <- do.call(rbind, table_list)
  return(final_table)
}

# fxn to calculate R2 and F-test p-values ----
calculate_balance_stats <- function(data, vars) {
  stats_list <- list()
  
  # create control group indicator
  data$control <- as.numeric(!(data$tpassigned | data$cashassigned | data$tpcashass))
  
  # only use variables that exist and have variation
  available_vars <- vars[vars %in% names(data)]
  available_vars <- available_vars[sapply(available_vars, function(v) length(unique(data[[v]][!is.na(data[[v]])])) > 1)]
  
  # therapy regression
  tp_data <- data[data$tpassigned == 1 | data$control == 1, ]
  if(nrow(tp_data) > 0 && length(available_vars) > 0) {
    tp_formula <- paste("tpassigned ~", paste(available_vars, collapse = " + "), "+ factor(tp_strata_alt)")
    tp_model <- lm(as.formula(tp_formula), data = tp_data)
    tp_r2 <- round(summary(tp_model)$r.squared, 2)
    tp_f_test <- tryCatch({
      baseline_coefs <- available_vars
      existing_coefs <- baseline_coefs[baseline_coefs %in% names(coef(tp_model))]
      if(length(existing_coefs) > 0) {
        f_result <- linearHypothesis(tp_model, existing_coefs)
        round(f_result$`Pr(>F)`[2], 2)
      } else NA
    }, error = function(e) NA)
    stats_list$tp <- c(tp_r2, tp_f_test)
  } else {
    stats_list$tp <- c(NA, NA)
  }
  
  # cash regression
  ca_data <- data[data$cashassigned == 1 | data$control == 1, ]
  if(nrow(ca_data) > 0 && length(available_vars) > 0) {
    ca_formula <- paste("cashassigned ~", paste(available_vars, collapse = " + "), "+ factor(cg_strata)")
    ca_model <- lm(as.formula(ca_formula), data = ca_data)
    ca_r2 <- round(summary(ca_model)$r.squared, 2)
    ca_f_test <- tryCatch({
      baseline_coefs <- available_vars
      existing_coefs <- baseline_coefs[baseline_coefs %in% names(coef(ca_model))]
      if(length(existing_coefs) > 0) {
        f_result <- linearHypothesis(ca_model, existing_coefs)
        round(f_result$`Pr(>F)`[2], 2)
      } else NA
    }, error = function(e) NA)
    stats_list$ca <- c(ca_r2, ca_f_test)
  } else {
    stats_list$ca <- c(NA, NA)
  }
  
  # both regression
  bo_data <- data[data$tpcashass == 1 | data$control == 1, ]
  if(nrow(bo_data) > 0 && length(available_vars) > 0) {
    bo_formula <- paste("tpcashass ~", paste(available_vars, collapse = " + "), "+ factor(cg_strata) + factor(tp_strata_alt)")
    bo_model <- lm(as.formula(bo_formula), data = bo_data)
    bo_r2 <- round(summary(bo_model)$r.squared, 2)
    bo_f_test <- tryCatch({
      baseline_coefs <- available_vars
      existing_coefs <- baseline_coefs[baseline_coefs %in% names(coef(bo_model))]
      if(length(existing_coefs) > 0) {
        f_result <- linearHypothesis(bo_model, existing_coefs)
        round(f_result$`Pr(>F)`[2], 2)
      } else NA
    }, error = function(e) NA)
    stats_list$bo <- c(bo_r2, bo_f_test)
  } else {
    stats_list$bo <- c(NA, NA)
  }
  
  return(stats_list)
}

# main table ----
table1_corrected <- create_table1_stata_method(baseline_data, available_vars, baseline_vars_mapping)

# balance statistics ----
balance_stats <- calculate_balance_stats(baseline_data, available_vars)

# add R2 and F-test p-value rows ----
r2_row <- data.frame(
  Variable = "R²",
  Mean = "",
  TP_Coeff = sprintf("%.2f", balance_stats$tp[1]),
  TP_p = "",
  CA_Coeff = sprintf("%.2f", balance_stats$ca[1]), 
  CA_p = "",
  BO_Coeff = sprintf("%.2f", balance_stats$bo[1]),
  BO_p = "",
  F_Test_P = "",
  stringsAsFactors = FALSE
)

pval_row <- data.frame(
  Variable = "p-value on F-statistic",
  Mean = "",
  TP_Coeff = sprintf("%.2f", balance_stats$tp[2]),
  TP_p = "",
  CA_Coeff = sprintf("%.2f", balance_stats$ca[2]),
  CA_p = "",
  BO_Coeff = sprintf("%.2f", balance_stats$bo[2]),
  BO_p = "",
  F_Test_P = "",
  stringsAsFactors = FALSE
)

# combine main table with additional rows ----
final_table <- rbind(table1_corrected, r2_row, pval_row)

# format table with proper rounding ----
formatted_table <- final_table |>
  kable(
    col.names = c(
      " ", "Sample Mean",
      "Coeff.", "p-value",  # assigned therapy
      "Coeff.", "p-value",  # assigned cash
      "Coeff.", "p-value",  # assigned both
      "F-test"              # F-test
    ),
    align = c("l", rep("c", 8)),
    caption = paste0("Test of randomization balance (N = ", nrow(baseline_data), ")"),
    row.names = FALSE
  ) |>
  kable_styling(
    bootstrap_options = c("striped", "hover", "condensed"),
    full_width = FALSE,
    position = "center",
    font_size = 12
  ) |>
  add_header_above(c(
    " " = 2,
    "Assigned therapy" = 2,
    "Assigned cash" = 2,
    "Assigned both" = 2,
    "p-value" = 1
  )) |>
  add_header_above(c(
    "TABLE 1—BASELINE SUMMARY STATISTICS AND TEST OF BALANCE FOR SELECT COVARIATES" = 9
  )) |>
  column_spec(1, bold = TRUE)

# print!! ----
print(formatted_table)

# export ----
kableExtra::save_kable(formatted_table, here("output/replication_table_1.html"))
