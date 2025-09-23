# Load required libraries
library(dplyr)
library(haven)
library(estimatr)
library(broom)
library(kableExtra)
library(car)

# Read the dataset
data <- read_dta("rep_pack/data/STYL_Final.dta")

# Filter to baseline round
baseline_data <- data[data$round == 1, ]

# Baseline variable mapping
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

# Function to create Table 1 with clustered SEs
create_table1 <- function(data, vars, var_labels, cluster_var = "strata") {
  
  table_list <- list()
  
  for (v in vars) {
    if (!v %in% names(data)) next
    
    var_data <- data[[v]]
    mean_val <- mean(var_data, na.rm = TRUE)
    sd_val <- sd(var_data, na.rm = TRUE)
    n_val <- sum(!is.na(var_data))
    
    # Regression with clustered SEs
    model <- lm_robust(
      formula = as.formula(paste0(v, " ~ tpassonly + cashassonly + tpcashass + factor(cg_strata) + factor(tp_strata_alt)")),
      data = data,
      clusters = data[[cluster_var]]
    )
    
    coef_table <- broom::tidy(model) %>%
      filter(term %in% c("tpassonly","cashassonly","tpcashass")) %>%
      mutate(
        estimate = round(estimate, 2),
        p.value = round(p.value, 2)
      )
    
    # Joint F-test (non-aliased coefficients)
    aliased <- is.na(coef(model))
    non_aliased <- rownames(coef(model))[!aliased][rownames(coef(model))[!aliased] %in% c("tpassonly","cashassonly","tpcashass")]
    joint_p <- if(length(non_aliased) > 1) {
      linearHypothesis(model, non_aliased, test = "F")$`Pr(>F)`[2] %>% round(2)
    } else NA
    
    table_list[[v]] <- data.frame(
      Variable = var_labels[[v]],
      Mean = sprintf("%.2f", mean_val),
      SD = sprintf("%.2f", sd_val),
      N = n_val,
      TP_Coeff = coef_table$estimate[coef_table$term=="tpassonly"],
      TP_p = coef_table$p.value[coef_table$term=="tpassonly"],
      CA_Coeff = coef_table$estimate[coef_table$term=="cashassonly"],
      CA_p = coef_table$p.value[coef_table$term=="cashassonly"],
      BO_Coeff = coef_table$estimate[coef_table$term=="tpcashass"],
      BO_p = coef_table$p.value[coef_table$term=="tpcashass"],
      F_Test_P = joint_p,
      stringsAsFactors = FALSE
    )
  }
  
  final_table <- do.call(rbind, table_list)
  return(final_table)
}

# Generate the table
table1 <- create_table1(baseline_data, available_vars, baseline_vars_mapping)

# # Format with kableExtra
# formatted_table <- table1 %>%
#   kable(
#     col.names = c("Variable", "Mean", "SD", "N",
#                   "Coeff.", "p-value",
#                   "Coeff.", "p-value",
#                   "Coeff.", "p-value",
#                   "p-value",
#                   "R²"),   # <-- include the 12th column
#     align = c("l", rep("c", 11)),
#     caption = paste0("Test of randomization balance (N = ", nrow(baseline_data), ")")
#   ) %>%
#   kable_styling(bootstrap_options = c("striped", "hover", "condensed"),
#                 full_width = FALSE, position = "center", font_size = 12) %>%
#   add_header_above(c("Sample" = 4,
#                      "Assigned therapy" = 2,
#                      "Assigned cash" = 2,
#                      "Assigned both" = 2,
#                      "F-test" = 1,
#                      "R²" = 1)) %>%  # <-- matches total columns
#   add_header_above(c("TABLE 1—BASELINE SUMMARY STATISTICS AND TEST OF BALANCE FOR SELECT COVARIATES" = 12)) %>%
#   column_spec(1, bold = TRUE)
# 
# # Display
# print(formatted_table)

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

# clean ----
# Assuming table1 already contains the correct math for TP, CA, BO
# Remove SD and N from display, keep only Variable, Mean, TP/CA/BO Coeff & p, F-test
# display_table <- table1 %>%
#   select(Variable, Mean, TP_Coeff, TP_p, CA_Coeff, CA_p, BO_Coeff, BO_p, F_Test_P)
# 
# # Add R² row
# r2_row <- data.frame(
#   Variable = "R²",
#   Sample_Mean = "",
#   TP_Coeff = round(tp_r2,2),
#   TP_p = "",
#   CA_Coeff = round(ca_r2,2),
#   CA_p = "",
#   BO_Coeff = round(bo_r2,2),
#   BO_p = "",
#   F_Test_P = "",
#   stringsAsFactors = FALSE
# )
# 
# # Add p-value on F-statistic row
# pval_row <- data.frame(
#   Variable = "p-value on F-statistic",
#   Sample_Mean = "",
#   TP_Coeff = round(tp_joint_p,2),
#   TP_p = "",
#   CA_Coeff = round(ca_joint_p,2),
#   CA_p = "",
#   BO_Coeff = round(bo_joint_p,2),
#   BO_p = "",
#   F_Test_P = "",
#   stringsAsFactors = FALSE
# )
# 
# display_table <- bind_rows(display_table, r2_row, pval_row)
# 
# # Format with kableExtra
# formatted_table <- display_table %>%
#   kable(
#     col.names = c("Variable", "Mean",
#                   "Coeff.", "p-value",
#                   "Coeff.", "p-value",
#                   "Coeff.", "p-value",
#                   "F-test"),
#     align = c("l", rep("c", 8)),
#     caption = paste0("Test of randomization balance (N = ", nrow(baseline_data), ")")
#   ) %>%
#   kable_styling(bootstrap_options = c("striped", "hover", "condensed"),
#                 full_width = FALSE, position = "center", font_size = 12) %>%
#   add_header_above(c("Sample" = 2,
#                      "Assigned therapy" = 2,
#                      "Assigned cash" = 2,
#                      "Assigned both" = 2,
#                      "F-test" = 1)) %>%
#   add_header_above(c("TABLE 1—BASELINE SUMMARY STATISTICS AND TEST OF BALANCE FOR SELECT COVARIATES" = 9)) %>%
#   column_spec(1, bold = TRUE) %>%
#   row_spec(nrow(display_table)-1, bold = TRUE) %>%  # R² row
#   row_spec(nrow(display_table), bold = TRUE)        # F-test row
# 
# print(formatted_table)
