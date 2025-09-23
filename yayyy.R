# fix committed theft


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

# Extract the exact baseline variables from the .do file with proper labels
# Create a mapping from variable names to labels as they appear in the published table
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

# Get the variable names (keys) for analysis
baseline_vars <- names(baseline_vars_mapping)

# Check which variables actually exist in the dataset
available_vars <- baseline_vars[baseline_vars %in% names(baseline_data)]
missing_vars <- baseline_vars[!baseline_vars %in% names(baseline_data)]

cat("Available variables:", length(available_vars), "out of", length(baseline_vars), "\n")
if (length(missing_vars) > 0) {
  cat("Missing variables:\n")
  for (var in missing_vars) {
    cat("  ", var, "->", baseline_vars_mapping[[var]], "\n")
  }
}

# You might need to check your actual variable names like this:
cat("\nActual variable names in your dataset (sample):\n")
cat(head(names(baseline_data), 20), sep = ", ")
cat("\n\nLook for variables that might match the missing ones with different names.\n")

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
        Variable = baseline_vars_mapping[[var]], # Use descriptive label instead of variable name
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
    caption = paste0("Test of randomization balance (N = ", nrow(baseline_data), ")"),
    row.names = FALSE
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
  column_spec(1, bold = TRUE) %>%  # Make variable names bold
  row_spec(nrow(balance_summary) - 1, bold = TRUE) %>%  # R-squared row
  row_spec(nrow(balance_summary), bold = TRUE)  # F-test p-value row

# Display the table
print(formatted_table)

# Summary information
cat("\n=== BASELINE BALANCE TABLE REPLICATION ===\n")
cat("Variables mapped:", length(baseline_vars), "\n")
cat("Variables found in data:", sum(baseline_vars %in% names(baseline_data)), "\n") 
cat("Sample size (baseline round):", nrow(baseline_data), "\n")

# Treatment assignment check
control_count <- sum(baseline_data$tpassigned == 0 & baseline_data$cashassigned == 0 & baseline_data$tpcashass == 0, na.rm = TRUE)
tp_count <- sum(baseline_data$tpassigned == 1, na.rm = TRUE)
ca_count <- sum(baseline_data$cashassigned == 1, na.rm = TRUE)
both_count <- sum(baseline_data$tpcashass == 1, na.rm = TRUE)

cat("Treatment assignment:")
cat("\n  Control:", control_count)
cat("\n  Assigned therapy:", tp_count)  
cat("\n  Assigned cash:", ca_count)
cat("\n  Assigned both:", both_count)
cat("\n  Total:", control_count + tp_count + ca_count + both_count)

# Check if any variables are missing from the dataset
missing_vars <- baseline_vars[!baseline_vars %in% names(baseline_data)]
if (length(missing_vars) > 0) {
  cat("\n\nMISSING VARIABLES from the dataset:\n")
  for (var in missing_vars) {
    cat("  ", var, "->", baseline_vars_mapping[[var]], "\n")
  }
  
  cat("\n\nTo find the correct variable names, try:")
  cat("\ngrep('age', names(baseline_data), value = TRUE)")
  cat("\ngrep('married|partner', names(baseline_data), value = TRUE, ignore.case = TRUE)")
  cat("\ngrep('school', names(baseline_data), value = TRUE, ignore.case = TRUE)")
  cat("\ngrep('disabled', names(baseline_data), value = TRUE, ignore.case = TRUE)")
  cat("\ngrep('faction|combat', names(baseline_data), value = TRUE, ignore.case = TRUE)")
  cat("\ngrep('profit|earn', names(baseline_data), value = TRUE, ignore.case = TRUE)")
  cat("\ngrep('homeless|sleep', names(baseline_data), value = TRUE, ignore.case = TRUE)")
}

# Find age-related variables
grep('age', names(baseline_data), value = TRUE, ignore.case = TRUE)

# Find marriage/partnership variables  
grep('married|partner', names(baseline_data), value = TRUE, ignore.case = TRUE)



# RTRTRT ----
# STEP 1: Find the exact variables used in the original Table 1
# Based on the published table, we need these variables with these exact sample means:

target_variables <- data.frame(
  label = c("Age", "Married or partnered", "Number of children <15 in household", 
            "Years of schooling", "Has any disabilities", "Ex-combatant",
            "Weekly cash earnings (US$)", "Currently sleeping on street", 
            "Savings stock (US$)", "Hours/week, illicit activities",
            "Hrs/week, agriculture", "Hrs/week, low-skill wage labor",
            "Hrs/week, in low-skill business", "Hrs/week, high-skill work",
            "Sells drugs", "Uses marijuana daily", "Uses hard drugs daily",
            "Committed theft, past 2 weeks"),
  target_mean = c(25.40, 0.16, 2.21, 7.72, 0.08, 0.38, 17.02, 0.24, 33.75, 
                  13.55, 0.36, 19.39, 11.53, 1.51, 0.20, 0.44, 0.15, 0.53),
  stringsAsFactors = FALSE
)

print("TARGET VARIABLES AND THEIR EXPECTED SAMPLE MEANS:")
print(target_variables)

# STEP 2: Function to find variables by sample mean matching
find_variable_by_mean <- function(baseline_data, target_mean, tolerance = 0.05) {
  candidates <- c()
  
  for (var_name in names(baseline_data)) {
    if (is.numeric(baseline_data[[var_name]])) {
      # Skip if all values are missing
      if (all(is.na(baseline_data[[var_name]]))) {
        next
      }
      
      var_mean <- mean(baseline_data[[var_name]], na.rm = TRUE)
      
      # Skip if mean calculation resulted in NA
      if (is.na(var_mean)) {
        next
      }
      
      if (abs(var_mean - target_mean) < tolerance) {
        n_obs <- sum(!is.na(baseline_data[[var_name]]))
        candidates <- c(candidates, paste0(var_name, " (mean: ", round(var_mean, 2), ", n: ", n_obs, ")"))
      }
    }
  }
  
  return(candidates)
}

# STEP 3: Search for each variable by matching sample means
print("\n=== SEARCHING FOR VARIABLES BY SAMPLE MEAN ===")

for (i in 1:nrow(target_variables)) {
  label <- target_variables$label[i]
  target_mean <- target_variables$target_mean[i]
  
  cat("\nSearching for:", label)
  cat("\nTarget mean:", target_mean)
  
  # Try different tolerances
  candidates <- find_variable_by_mean(baseline_data, target_mean, tolerance = 0.05)
  if (length(candidates) == 0) {
    candidates <- find_variable_by_mean(baseline_data, target_mean, tolerance = 0.1)
  }
  if (length(candidates) == 0) {
    candidates <- find_variable_by_mean(baseline_data, target_mean, tolerance = 0.2)
  }
  
  if (length(candidates) > 0) {
    cat("\nPossible matches:")
    for (candidate in candidates) {
      cat("\n  ", candidate)
    }
  } else {
    cat("\nNo matches found!")
  }
  cat("\n", rep("-", 50))
}

# STEP 4: Also search by variable name patterns
print("\n\n=== SEARCHING BY NAME PATTERNS ===")

search_patterns <- list(
  "Age" = c("age"),
  "Married/partnered" = c("married", "partner", "livepartner"),
  "Children <15" = c("child", "hh.*15", "under15", "hhunder15"),
  "Schooling" = c("school", "educ"),
  "Disabilities" = c("disab"),
  "Ex-combatant" = c("combat", "faction", "fight", "war"),
  "Earnings" = c("earn", "profit", "income", "cash"),
  "Sleeping on street" = c("homeless", "sleep", "street"),
  "Savings" = c("sav", "stock"),
  "Illicit activities" = c("illicit"),
  "Agriculture" = c("agric"),
  "Wage labor" = c("wage", "labor"),
  "Business" = c("biz", "business"),
  "High-skill work" = c("skill", "nonaghigh"),
  "Drugs" = c("drug", "sell"),
  "Marijuana" = c("marij", "grass"),
  "Hard drugs" = c("hard.*drug"),
  "Theft" = c("theft", "steal")
)

for (category in names(search_patterns)) {
  cat("\n", category, ":\n")
  patterns <- search_patterns[[category]]
  
  for (pattern in patterns) {
    matches <- grep(pattern, names(baseline_data), value = TRUE, ignore.case = TRUE)
    matches_baseline <- grep(paste0(pattern, ".*_b"), names(baseline_data), value = TRUE, ignore.case = TRUE)
    
    if (length(matches_baseline) > 0) {
      cat("  Pattern '", pattern, "_b': ", paste(matches_baseline, collapse = ", "), "\n")
    } else if (length(matches) > 0) {
      cat("  Pattern '", pattern, "': ", paste(head(matches, 5), collapse = ", "), "\n")
    }
  }
}

# STEP 5: Check sample sizes and treatment assignment
print("\n=== SAMPLE SIZE CHECK ===")
cat("Total observations in baseline_data:", nrow(baseline_data), "\n")
cat("Should be around 999 for Table 1\n")

# Check treatment assignment
if (all(c("tpassigned", "cashassigned", "tpcashass") %in% names(baseline_data))) {
  control <- sum(baseline_data$tpassigned == 0 & baseline_data$cashassigned == 0 & baseline_data$tpcashass == 0, na.rm = TRUE)
  therapy <- sum(baseline_data$tpassigned == 1 & baseline_data$cashassigned == 0 & baseline_data$tpcashass == 0, na.rm = TRUE)
  cash <- sum(baseline_data$tpassigned == 0 & baseline_data$cashassigned == 1 & baseline_data$tpcashass == 0, na.rm = TRUE)
  both <- sum(baseline_data$tpassigned == 0 & baseline_data$cashassigned == 0 & baseline_data$tpcashass == 1, na.rm = TRUE)
  
  cat("Treatment assignment:")
  cat("\n  Control:", control)
  cat("\n  Therapy only:", therapy)
  cat("\n  Cash only:", cash)
  cat("\n  Both:", both)
  cat("\n  Total:", control + therapy + cash + both)
}

# YTYTYTY ----
# DIAGNOSE TREATMENT CODING ISSUE

# Check the actual treatment assignment variables
cat("=== TREATMENT VARIABLE INVESTIGATION ===\n")

# Check all variables with "treat" or "assign" 
treat_vars <- grep("treat|assign", names(baseline_data), value = TRUE, ignore.case = TRUE)
cat("Treatment-related variables:", paste(treat_vars, collapse = ", "), "\n\n")

# Check the current treatment variables
cat("Current treatment variable crosstabs:\n")
if (all(c("tpassigned", "cashassigned", "tpcashass") %in% names(baseline_data))) {
  cat("tpassigned values:")
  print(table(baseline_data$tpassigned, useNA = "always"))
  cat("cashassigned values:")
  print(table(baseline_data$cashassigned, useNA = "always"))
  cat("tpcashass values:")
  print(table(baseline_data$tpcashass, useNA = "always"))
  
  # Three-way crosstab
  cat("\nThree-way crosstab:\n")
  print(table(baseline_data$tpassigned, baseline_data$cashassigned, baseline_data$tpcashass, 
              dnn = c("tpassigned", "cashassigned", "tpcashass"), useNA = "always"))
}

# Look for a single treatment variable that might encode all groups
single_treat_vars <- grep("^treat|assignment|group|arm", names(baseline_data), value = TRUE, ignore.case = TRUE)
cat("\nSingle treatment variables:", paste(single_treat_vars, collapse = ", "), "\n")

for (var in single_treat_vars) {
  if (var %in% names(baseline_data)) {
    cat("\n", var, "values:")
    print(table(baseline_data[[var]], useNA = "always"))
  }
}

# Check if there are variables like "tpassonly", "cashassonly", "tpcashass" from the original code
original_vars <- c("control", "tpassonly", "cashassonly", "tpcashass", "treatment")
existing_original <- original_vars[original_vars %in% names(baseline_data)]
cat("\nOriginal treatment variables found:", paste(existing_original, collapse = ", "), "\n")

for (var in existing_original) {
  cat("\n", var, "values:")
  print(table(baseline_data[[var]], useNA = "always"))
}

# The issue might be that we need to create the right treatment indicators
# Based on the original .do file, the correct indicators should be:
# control = not assigned to any treatment
# tpassonly = assigned therapy but not cash  
# cashassonly = assigned cash but not therapy
# tpcashass = assigned both therapy and cash

cat("\n=== PROPOSED FIX ===\n")
cat("Based on the .do file, we need to create these treatment indicators:\n")
cat("- control: tpassigned=0 & cashassigned=0\n") 
cat("- tpassonly: tpassigned=1 & cashassigned=0\n")
cat("- cashassonly: tpassigned=0 & cashassigned=1\n") 
cat("- tpcashass: tpassigned=1 & cashassigned=1\n")

# Create the correct treatment indicators
baseline_data$control <- as.numeric(baseline_data$tpassigned == 0 & baseline_data$cashassigned == 0)
baseline_data$tpassonly <- as.numeric(baseline_data$tpassigned == 1 & baseline_data$cashassigned == 0)  
baseline_data$cashassonly <- as.numeric(baseline_data$tpassigned == 0 & baseline_data$cashassigned == 1)
baseline_data$tpcashass <- as.numeric(baseline_data$tpassigned == 1 & baseline_data$cashassigned == 1)

cat("\nNew treatment indicators:\n")
cat("Control:", sum(baseline_data$control, na.rm = TRUE), "\n")
cat("Therapy only:", sum(baseline_data$tpassonly, na.rm = TRUE), "\n")
cat("Cash only:", sum(baseline_data$cashassonly, na.rm = TRUE), "\n") 
cat("Both:", sum(baseline_data$tpcashass, na.rm = TRUE), "\n")
cat("Total:", sum(baseline_data$control + baseline_data$tpassonly + baseline_data$cashassonly + baseline_data$tpcashass, na.rm = TRUE), "\n")

# Now test a regression with correct treatment coding
cat("\n=== TEST REGRESSION WITH CORRECTED TREATMENT CODING ===\n")

if ("age_b" %in% names(baseline_data)) {
  cat("Testing with age_b:\n")
  cat("Sample mean:", round(mean(baseline_data$age_b, na.rm = TRUE), 2), "\n")
  
  # Use the original .do file specification:
  # reg age_b tpassonly cashassonly tpcashass [controls]
  model <- lm(age_b ~ tpassonly + cashassonly + tpcashass, data = baseline_data)
  coef_table <- summary(model)$coefficients
  
  cat("\nRegression results:\n")
  print(round(coef_table, 3))
  
  cat("\nCompare with published (Age row):\n")
  cat("Published: tpassigned=-0.16 (p=0.68), cashassigned=0.19 (p=0.59), tpcashass=-0.18 (p=0.68)\n")
  cat("Our results:\n")
  cat("  tpassonly coeff:", round(coef_table["tpassonly", "Estimate"], 2), 
      "(p=", round(coef_table["tpassonly", "Pr(>|t|)"], 2), ")\n")
  cat("  cashassonly coeff:", round(coef_table["cashassonly", "Estimate"], 2),
      "(p=", round(coef_table["cashassonly", "Pr(>|t|)"], 2), ")\n")
  cat("  tpcashass coeff:", round(coef_table["tpcashass", "Estimate"], 2),
      "(p=", round(coef_table["tpcashass", "Pr(>|t|)"], 2), ")\n")
}

# If the numbers still don't match, we need to check for additional controls or sample restrictions