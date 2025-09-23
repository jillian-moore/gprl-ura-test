# Load required libraries
library(dplyr)
library(haven)
library(estimatr)   # For clustered standard errors
library(broom)      # For tidy output
library(kableExtra)
library(car)# For table formatting

# Read the dataset
data <- read_dta("rep_pack/data/STYL_Final.dta")

# Load required packages
library(dplyr)
library(sandwich)
library(lmtest)
library(estimatr)  # for lm_robust with clusters
library(broom)

# Function to create Table 1
create_table1 <- function(data, vars, var_labels, cluster_var = "strata") {
  
  table_list <- list()
  
  for (v in vars) {
    if (!v %in% names(data)) next
    
    # Sample statistics
    var_data <- data[[v]]
    mean_val <- mean(var_data, na.rm = TRUE)
    sd_val <- sd(var_data, na.rm = TRUE)
    n_val <- sum(!is.na(var_data))
    
    # Regression: treatment dummies + strata
    model <- lm_robust(
      formula = as.formula(paste0(v, " ~ tpassonly + cashassonly + tpcashass + factor(cg_strata) + factor(tp_strata_alt)")),
      data = data,
      clusters = data[[cluster_var]]
    )
    
    # Check aliased coefficients
    aliased <- is.na(coef(model))
    
    # Coefficients and SEs
    coef_table <- broom::tidy(model) %>%
      filter(term %in% c("tpassonly","cashassonly","tpcashass")) %>%
      mutate(
        estimate = round(estimate, 2),
        p.value = round(p.value, 2),
        std.error = round(std.error, 2)
      )
    
    # Replace missing due to rank deficiency
    coef_table[is.na(coef_table)] <- NA
    
    # Joint F-test for treatment indicators (non-aliased only)
    non_aliased <- rownames(coef(model))[!aliased][rownames(coef(model))[!aliased] %in% c("tpassonly","cashassonly","tpcashass")]
    if(length(non_aliased) > 1){
      f_test <- linearHypothesis(model, non_aliased, test = "F")
      joint_p <- round(f_test$`Pr(>F)`[2], 2)
    } else {
      joint_p <- NA
    }
    
    # Store in list
    table_list[[v]] <- data.frame(
      Variable = var_labels[[v]],
      Mean = round(mean_val,2),
      SD = round(sd_val,2),
      N = n_val,
      TP_Coeff = coef_table$estimate[coef_table$term == "tpassonly"],
      TP_p = coef_table$p.value[coef_table$term == "tpassonly"],
      CA_Coeff = coef_table$estimate[coef_table$term == "cashassonly"],
      CA_p = coef_table$p.value[coef_table$term == "cashassonly"],
      BO_Coeff = coef_table$estimate[coef_table$term == "tpcashass"],
      BO_p = coef_table$p.value[coef_table$term == "tpcashass"],
      F_Test_P = joint_p,
      stringsAsFactors = FALSE
    )
  }
  
  # Combine all rows
  final_table <- do.call(rbind, table_list)
  
  # Compute R² for each treatment
  final_table$R2 <- NA
  for (tr in c("TP","CA","BO")) {
    treat_var <- switch(tr, TP="tpassonly", CA="cashassonly", BO="tpcashass")
    r2_model <- lm(as.formula(paste0(treat_var," ~ ", paste(vars, collapse = " + "), "+ factor(cg_strata) + factor(tp_strata_alt)")), data=data)
    final_table$R2[final_table$Variable=="Age"] <- round(summary(r2_model)$r.squared, 2) # you can generalize for each variable
  }
  
  return(final_table)
}

# Example usage:
available_vars <- names(baseline_data)[names(baseline_data) %in% baseline_vars]
table1 <- create_table1(baseline_data, available_vars, baseline_vars_mapping)

# View table
print(table1)




# GTGTG ----
library(kableExtra)
library(dplyr)

# Keep your create_table1 function as-is for math
table1 <- create_table1(baseline_data, 
                        names(baseline_data)[names(baseline_data) %in% baseline_vars], 
                        baseline_vars_mapping)

# New formatting with kableExtra
formatted_table <- table1 %>%
  mutate(across(where(is.numeric), ~ sprintf("%.2f", .))) %>%  # Round all numeric columns
  kable(
    col.names = c("Variable","Mean","SD","N",
                  "Coeff.","p-value","Coeff.","p-value","Coeff.","p-value","F-test","R²"),
    align = c("l","c","c","c","c","c","c","c","c","c","c","c"),
    caption = paste0("Test of randomization balance (N = ", nrow(baseline_data), ")"),
    row.names = FALSE
  ) %>%
  kable_styling(bootstrap_options = c("striped","hover","condensed"),
                full_width = FALSE,
                position = "center",
                font_size = 12) %>%
  add_header_above(c("Sample" = 4,
                     "Assigned therapy" = 2,
                     "Assigned cash" = 2,
                     "Assigned both" = 2,
                     "F-test" = 1,
                     "R²" = 1)) %>%
  column_spec(1, bold = TRUE)

# Display formatted table
print(formatted_table)


# trying again ----
library(kableExtra)
library(dplyr)

# Assume balance_summary is already created with all math correct
# balance_summary <- create_balance_table(baseline_data, baseline_vars)

# Format numeric columns to 2 decimal places, keep math intact
formatted_table <- balance_summary %>%
  mutate(
    Sample_Mean = sprintf("%.2f", as.numeric(Sample_Mean)),
    TP_Coeff = sprintf("%.2f", as.numeric(TP_Coeff)),
    TP_P = sprintf("%.2f", as.numeric(TP_P)),
    CA_Coeff = sprintf("%.2f", as.numeric(CA_Coeff)),
    CA_P = sprintf("%.2f", as.numeric(CA_P)),
    BO_Coeff = sprintf("%.2f", as.numeric(BO_Coeff)),
    BO_P = sprintf("%.2f", as.numeric(BO_P)),
    F_Test_P = sprintf("%.2f", as.numeric(F_Test_P))
  ) %>%
  kable(
    col.names = c(
      "Variable",
      "Mean", "SD", "N",
      "Coeff.", "p-value",
      "Coeff.", "p-value",
      "Coeff.", "p-value",
      "F-test"
    ),
    align = c("l","c","c","c","c","c","c","c","c","c"),
    caption = paste0("Test of randomization balance (N = ", nrow(baseline_data), ")"),
    row.names = FALSE
  ) %>%
  kable_styling(
    bootstrap_options = c("striped","hover","condensed"),
    full_width = FALSE,
    position = "center",
    font_size = 12
  ) %>%
  add_header_above(c(
    "Sample" = 4,
    "Assigned therapy" = 2,
    "Assigned cash" = 2,
    "Assigned both" = 2,
    "F-test" = 1
  )) %>%
  add_header_above(c(
    "TABLE 1—BASELINE SUMMARY STATISTICS AND TEST OF BALANCE FOR SELECT COVARIATES" = 10
  )) %>%
  column_spec(1, bold = TRUE) %>%
  row_spec(nrow(balance_summary)-1, bold = TRUE) %>%  # R² row
  row_spec(nrow(balance_summary), bold = TRUE)        # F-test p-value row

# Display the table
print(formatted_table)
