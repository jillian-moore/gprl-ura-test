treat_vars <- grep("treat|assign", names(baseline_data), value = TRUE, ignore.case = TRUE)
cat("Treatment-related variables:", paste(treat_vars, collapse = ", "), "\n\n")

print(table(baseline_data$tpassigned))
print(table(baseline_data$cashassigned))
print(table(baseline_data$tpcashass))

baseline_data$control <- as.numeric(baseline_data$tpassigned == 0 & baseline_data$cashassigned == 0)
baseline_data$tpassonly <- as.numeric(baseline_data$tpassigned == 1 & baseline_data$cashassigned == 0)  
baseline_data$cashassonly <- as.numeric(baseline_data$tpassigned == 0 & baseline_data$cashassigned == 1)
baseline_data$tpcashass <- as.numeric(baseline_data$tpassigned == 1 & baseline_data$cashassigned == 1)

cat("Control:", sum(baseline_data$control, na.rm=TRUE))
cat("Therapy only:", sum(baseline_data$tpassonly, na.rm=TRUE))
cat("Cash only:", sum(baseline_data$cashassonly, na.rm=TRUE))
cat("Both:", sum(baseline_data$tpcashass, na.rm=TRUE))

model <- lm(age_b ~ tpassonly + cashassonly + tpcashass, data = baseline_data)
coef_table <- summary(model)$coefficients
print(round(coef_table, 3))

reg_formula <- as.formula(paste(var, "~ tpassonly + cashassonly + tpcashass"))

balance_summary <- create_balance_table_corrected(
  baseline_data, 
  baseline_vars, 
  baseline_vars_mapping
)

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

