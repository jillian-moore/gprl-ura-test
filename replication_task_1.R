# Replication Task 1 ----

# libraries ----
library(dplyr)
library(haven)
library(estimatr)
library(broom)
library(kableExtra)

# load data ----
data <- read_dta("rep_pack/data/STYL_Final.dta")

# only examine baseline data, like in the AER.do file
baseline_data <- data[data$round == 1, ]

# map var names to the human explanations from the PDF
# come back to check the criminal one??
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

# create table 1 with checks----
create_table1_safe <- function(data, vars, var_labels, cluster_var = "strata") {
  
  # set empty list to fill
  table_list <- list()
  
  # loop through vars
  for (v in vars) {
    if (!v %in% names(data)) next
    
    var_data <- data[[v]]
    mean_val <- mean(var_data, na.rm = TRUE)
    
    # fit model safely
    model <- lm_robust(
      formula = as.formula(
        paste0(v, " ~ tpassonly + cashassonly + tpcashass + factor(cg_strata) + factor(tp_strata_alt)")
      ),
      data = data,
      clusters = data[[cluster_var]],
      se_type = "CR2"
    )
    
    # extract coefficients
    coef_tbl <- broom::tidy(model) |>
      filter(term %in% c("tpassonly","cashassonly","tpcashass")) |>
      mutate(
        estimate = ifelse(is.na(estimate), "NA", sprintf("%.2f", estimate)),
        p.value = ifelse(is.na(p.value), "NA", sprintf("%.3f", p.value))
      )
    
    # safe joint F-test (because i was having issues with multicollinearity)
    non_aliased <- coef_tbl$term[coef_tbl$estimate != "NA"]
    joint_p <- if(length(non_aliased) > 1){
      tryCatch({
        linearHypothesis(model, non_aliased, test="F")$`Pr(>F)`[2] |> round(3)
      }, error = function(e) "NA")
    } else "NA"
    
    # now use our table list to pull everything together
    table_list[[v]] <- data.frame(
      Variable = var_labels[[v]],
      Mean = sprintf("%.2f", mean_val),
      TP_Coeff = coef_tbl$estimate[coef_tbl$term=="tpassonly"] %||% "NA",
      TP_p = coef_tbl$p.value[coef_tbl$term=="tpassonly"] %||% "NA",
      CA_Coeff = coef_tbl$estimate[coef_tbl$term=="cashassonly"] %||% "NA",
      CA_p = coef_tbl$p.value[coef_tbl$term=="cashassonly"] %||% "NA",
      BO_Coeff = coef_tbl$estimate[coef_tbl$term=="tpcashass"] %||% "NA",
      BO_p = coef_tbl$p.value[coef_tbl$term=="tpcashass"] %||% "NA",
      F_Test_P = joint_p,
      stringsAsFactors = FALSE
    )
  }
  
  # the final table
  final_table <- do.call(rbind, table_list)
  return(final_table)
}

# call the fxn
table1_safe <- create_table1_safe(baseline_data, available_vars, baseline_vars_mapping)

# format table 1 ----
formatted_table <- table1_safe |>
  kable(
    col.names = c(
      " ", "Sample Mean",
      "Coeff.", "p-value",  # assigned therapy
      "Coeff.", "p-value",  # assigned cash
      "Coeff.", "p-value",  # assigned both
      "F-test"              # F-test
    ),
    align = c("l", rep("c", 7)),
    caption = paste0("Test of randomization balance (N = ", nrow(baseline_data), ")"),
    row.names = FALSE
  ) |>
  kable_styling(
    bootstrap_options = c("striped", "hover", "condensed"),
    full_width = FALSE,
    position = "center",
    font_size = 12
  ) |>
  # create the like double header columns
  add_header_above(c(
    " " = 2,
    "Assigned therapy" = 2,
    "Assigned cash" = 2,
    "Assigned both" = 2,
    "p-value" = 1
  )) |>
  # add the title
  add_header_above(c(
    "TABLE 1—BASELINE SUMMARY STATISTICS AND TEST OF BALANCE FOR SELECT COVARIATES" = 9
  )) |>
  column_spec(1, bold = TRUE)

# print table! ----
print(formatted_table)

# export ----
kableExtra::save_kable(formatted_table, "Table1_Baseline.html")
