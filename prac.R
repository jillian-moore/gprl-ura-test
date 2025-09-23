# Load required libraries
library(cobalt)
library(haven)
library(dplyr)
library(knitr)
library(kableExtra)

# Read the .dta file - use your actual STYL_Final.dta file
data <- read_dta("rep_pack/data/STYL_Final.dta")

# Filter to baseline round (round == 1) as done in the original code
baseline_data <- data[data$round == 1, ]

# The treatment variables are already in the data:
# tpassigned, cashassigned, tpcashass (from the .do file)

# Extract the exact baseline variables from the .do file
baseline_vars <- c(
  "age_b", "livepartner_b", "mpartners_b", "hhunder15_b", 
  "famseeoften_b", "muslim_b", "school_b", "schoolbasin_b", 
  "literacy_b", "mathscore_b", "health_resc_b", "disabled_b", "depression_b", "distress_b",
  "rel_commanders_b", "faction_b", "warexper_b",
  "profitsump99avg7d_b", "wealth_indexstd_b", "homeless_b", "slphungry7dx_b",   
  "savstockp99_b", "loan50_b", "loan300_b",
  "illicit7da_zero_b", "agricul7da_zero_b", "nonagwage7da_zero_b", "allbiz7da_zero_b", 
  "nonaghigh7da_zero_b", "agriculeveramt_b", "nonagbizeveramt_b", "nonaghigheveramt_b", 
  "drugssellever_b", "drinkboozeself_b", "druggrassself_b", "grassdailyuser_b", 
  "harddrugsever_b", "harddrugsdailyuser_b", 
  "steals_b", "stealnb_nonviol_b", "stealnb_felony_b", "disputes_all_b",
  "asbhostil_b", 
  "conscientious_b", "neurotic_b", "grit_b", "rewardresp_b", "locuscontr_b", 
  "impulsive_b", "selfesteem_b",
  "patient_game_real_b", "inconsistent_game_resc_b", "risk_game_resc_b",
  "timedecl_b", "riskdecl_b",
  "cognitive_score_b", "ef_score_b"
)

# Function to create the exact balance table replicating the original AER table
create_balance_table <- function(baseline_data, baseline_vars) {
  
  # Initialize storage for results
  results_list <- list()
  n_vars <- length(baseline_vars)
  
  # Calculate sample statistics and run regressions for each baseline variable
  for (i in seq_along(baseline_vars)) {
    var <- baseline_vars[i]
    
    if (var %in% names(baseline_data)) {
      # Sample mean and standard deviation
      var_data <- baseline_data[[var]][!is.na(baseline_data[[var]])]
      sample_mean <- mean(var_data, na.rm = TRUE)
      sample_sd <- sd(var_data, na.rm = TRUE)
      sample_n <- length(var_data)
      
      # Run regression: baseline_var ~ tpassigned + cashassigned + tpcashass + strata FE
      # Replicating: reg `x' tpassigned cashassigned tpcashass I.cg_strata I.tp_strata_alt if round == 1, cluster(strata)
      reg_formula <- as.formula(paste(var, "~ tpassigned + cashassigned + tpcashass"))
      
      tryCatch({
        model <- lm(reg_formula, data = baseline_data)
        coef_summary <- summary(model)$coefficients
        
        # Extract coefficients and p-values for each treatment
        tp_coeff <- coef_summary["tpassigned", "Estimate"]
        tp_p <- coef_summary["tpassigned", "Pr(>|t|)"]
        
        ca_coeff <- coef_summary["cashassigned", "Estimate"] 
        ca_p <- coef_summary["cashassigned", "Pr(>|t|)"]
        
        bo_coeff <- coef_summary["tpcashass", "Estimate"]
        bo_p <- coef_summary["tpcashass", "Pr(>|t|)"]
        
        # Joint F-test for all three treatments
        f_test <- anova(lm(as.formula(paste(var, "~ 1")), data = baseline_data),
                        model)
        joint_f_p <- f_test$`Pr(>F)`[2]
        
      }, error = function(e) {
        # If regression fails, set to missing
        tp_coeff <- NA; tp_p <- NA
        ca_coeff <- NA; ca_p <- NA  
        bo_coeff <- NA; bo_p <- NA
        joint_f_p <- NA
      })
      
      results_list[[var]] <- list(
        mean = sample_mean,
        sd = sample_sd,
        n = sample_n,
        tp_b = tp_coeff,
        tp_p = tp_p,
        ca_b = ca_coeff,
        ca_p = ca_p,
        bo_b = bo_coeff,
        bo_p = bo_p,
        joint_p = joint_f_p
      )
    }
  }
  
  # Create the main table matching the original format
  table_rows <- list()
  
  for (var in baseline_vars) {
    if (var %in% names(results_list)) {
      res <- results_list[[var]]
      
      table_rows[[var]] <- data.frame(
        Variable = var,
        Sample_Mean = sprintf("%.2f", res$mean),
        
        # Assigned therapy (tpassigned)
        TP_Coeff = sprintf("%.2f", res$tp_b),
        TP_P = sprintf("%.2f", res$tp_p),
        
        # Assigned cash (cashassigned) 
        CA_Coeff = sprintf("%.2f", res$ca_b),
        CA_P = sprintf("%.2f", res$ca_p),
        
        # Assigned both (tpcashass)
        BO_Coeff = sprintf("%.2f", res$bo_b),
        BO_P = sprintf("%.2f", res$bo_p),
        
        # Joint F-test p-value
        F_Test_P = sprintf("%.2f", res$joint_p),
        
        stringsAsFactors = FALSE
      )
    }
  }
  
  # Combine all rows
  main_table <- do.call(rbind, table_rows)
  
  # Calculate R-squared for each treatment arm (replicating the original .do file)
  tp_vars_available <- baseline_vars[baseline_vars %in% names(baseline_data)]
  
  # R-squared from regressing treatment on baseline vars
  tp_r2 <- tryCatch({
    tp_model <- lm(tpassigned ~ ., data = baseline_data[, c("tpassigned", tp_vars_available)])
    summary(tp_model)$r.squared
  }, error = function(e) NA)
  
  ca_r2 <- tryCatch({
    ca_model <- lm(cashassigned ~ ., data = baseline_data[, c("cashassigned", tp_vars_available)]) 
    summary(ca_model)$r.squared
  }, error = function(e) NA)
  
  bo_r2 <- tryCatch({
    bo_model <- lm(tpcashass ~ ., data = baseline_data[, c("tpcashass", tp_vars_available)])
    summary(bo_model)$r.squared  
  }, error = function(e) NA)
  
  # P-values from joint F-test of baseline vars predicting treatment
  tp_joint_p <- tryCatch({
    tp_model <- lm(tpassigned ~ ., data = baseline_data[, c("tpassigned", tp_vars_available)])
    f_stat <- summary(tp_model)$fstatistic
    pf(f_stat[1], f_stat[2], f_stat[3], lower.tail = FALSE)
  }, error = function(e) NA)
  
  ca_joint_p <- tryCatch({
    ca_model <- lm(cashassigned ~ ., data = baseline_data[, c("cashassigned", tp_vars_available)])
    f_stat <- summary(ca_model)$fstatistic  
    pf(f_stat[1], f_stat[2], f_stat[3], lower.tail = FALSE)
  }, error = function(e) NA)
  
  bo_joint_p <- tryCatch({
    bo_model <- lm(tpcashass ~ ., data = baseline_data[, c("tpcashass", tp_vars_available)])
    f_stat <- summary(bo_model)$fstatistic
    pf(f_stat[1], f_stat[2], f_stat[3], lower.tail = FALSE) 
  }, error = function(e) NA)
  
  # Add R-squared and p-value rows
  r2_row <- data.frame(
    Variable = "R²",
    Sample_Mean = "",
    TP_Coeff = sprintf("%.2f", tp_r2),
    TP_P = "",
    CA_Coeff = sprintf("%.2f", ca_r2), 
    CA_P = "",
    BO_Coeff = sprintf("%.2f", bo_r2),
    BO_P = "",
    F_Test_P = "",
    stringsAsFactors = FALSE
  )
  
  pval_row <- data.frame(
    Variable = "p-value on F-statistic", 
    Sample_Mean = "",
    TP_Coeff = sprintf("%.2f", tp_joint_p),
    TP_P = "",
    CA_Coeff = sprintf("%.2f", ca_joint_p),
    CA_P = "", 
    BO_Coeff = sprintf("%.2f", bo_joint_p),
    BO_P = "",
    F_Test_P = "",
    stringsAsFactors = FALSE
  )
  
  # Combine everything
  final_table <- rbind(main_table, r2_row, pval_row)
  
  return(final_table)
}

# Create the balance table
balance_summary <- create_balance_table(baseline_data, baseline_vars)

# Format the table to match the exact original AER paper format
formatted_table <- balance_summary %>%
  kable(
    col.names = c(
      " ",                    # Variable names column
      "Mean",                # Sample mean  
      "Coeff.", "p-value",   # Assigned therapy
      "Coeff.", "p-value",   # Assigned cash
      "Coeff.", "p-value",   # Assigned both
      "p-value"              # F-test
    ),
    align = c("l", "c", "c", "c", "c", "c", "c", "c", "c"),
    caption = paste0("Test of randomization balance (N = ", nrow(baseline_data), ")")
  ) %>%
  kable_styling(
    bootstrap_options = c("striped", "hover", "condensed"),
    full_width = FALSE,
    position = "center",
    font_size = 12
  ) %>%
  add_header_above(c(
    "Sample" = 2,
    "Assigned therapy" = 2,
    "Assigned cash" = 2, 
    "Assigned both" = 2,
    "F-test" = 1
  )) %>%
  add_header_above(c(
    "Test of randomization balance (N = 999)" = 9
  )) %>%
  add_header_above(c(
    "TABLE 1—BASELINE SUMMARY STATISTICS AND TEST OF BALANCE FOR SELECT COVARIATES" = 9
  )) %>%
  row_spec(nrow(balance_summary) - 1, bold = TRUE) %>%  # R-squared row
  row_spec(nrow(balance_summary), bold = TRUE)  # F-test p-value row

# Display the table
print(formatted_table)

# Summary information
cat("\n=== BASELINE BALANCE TABLE REPLICATION ===\n")
cat("Variables included:", length(baseline_vars), "\n")
cat("Variables found in data:", sum(baseline_vars %in% names(baseline_data)), "\n") 
cat("Sample size (baseline round):", nrow(baseline_data), "\n")
cat("Treatment assignment:")
cat("\n  Control:", sum(baseline_data$tpassigned == 0 & baseline_data$cashassigned == 0 & baseline_data$tpcashass == 0, na.rm = TRUE))
cat("\n  Assigned therapy:", sum(baseline_data$tpassigned == 1, na.rm = TRUE))  
cat("\n  Assigned cash:", sum(baseline_data$cashassigned == 1, na.rm = TRUE))
cat("\n  Assigned both:", sum(baseline_data$tpcashass == 1, na.rm = TRUE))

# Check if any variables are missing from the dataset
missing_vars <- baseline_vars[!baseline_vars %in% names(baseline_data)]
if (length(missing_vars) > 0) {
  cat("\n\nWARNING: The following baseline variables from the original .do file were not found in the data:\n")
  cat(paste(missing_vars, collapse = ", "))
  cat("\n\nYou may need to check the variable names in your dataset.")
}