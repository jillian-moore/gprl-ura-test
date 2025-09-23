# ===============================
# STYL Table 2 - Working Version  
# Based on successful approach
# ===============================

library(dplyr)
library(haven)
library(broom)
library(tidyr)
library(knitr)
library(stringr)
library(kableExtra)
library(tinytex)

# -------------------------------
# 1. Load dataset
# -------------------------------
df <- read_dta("rep_pack/data/STYL_Final.dta")

# -------------------------------
# 2. Define rounds and treatments
# -------------------------------
round_st <- 1
round_lt <- 5
treatment_vars <- c("tpassonly", "cashassonly", "tpcashass")

# -------------------------------
# 3. Base covariates (subset that are most likely to exist)
# -------------------------------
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

# -------------------------------
# 4. Table 2 Outcome Composites (based on Stata dvs_t2 global)
# -------------------------------
table2_composites <- list(
  fam_asb = c("drugssellever", "stealnb", "disputes_all_z", "carryweapon", "arrested", "asbhostilstd", "domabuse_z"),
  drugssellever = "drugssellever",  # Individual variable
  stealnb = "stealnb",              # Individual variable  
  disputes_all_z = "disputes_all_z", # Individual variable
  carryweapon = "carryweapon",       # Individual variable
  arrested = "arrested",             # Individual variable
  asbhostilstd = "asbhostilstd",     # Individual variable
  domabuse_z = "domabuse_z"          # Individual variable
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

# -------------------------------
# 5. Create composite variables
# -------------------------------
cat("=== CREATING COMPOSITE VARIABLES ===\n")

# Function to compute composite (standardized mean)
compute_composite <- function(df, vars, suffix = "") {
  # Add suffix to variable names
  if (suffix != "") {
    vars_with_suffix <- paste0(vars, "_", suffix)
  } else {
    vars_with_suffix <- vars
  }
  
  # Keep only variables that exist
  existing_vars <- vars_with_suffix[vars_with_suffix %in% names(df)]
  
  if (length(existing_vars) == 0) {
    cat(sprintf("No variables found for composite with suffix %s\n", suffix))
    return(rep(NA_real_, nrow(df)))
  }
  
  if (length(existing_vars) == 1) {
    # If only one variable, just return it (don't standardize)
    return(df[[existing_vars[1]]])
  }
  
  # For multiple variables, create standardized mean
  cat(sprintf("Creating composite from: %s\n", paste(existing_vars, collapse = ", ")))
  return(rowMeans(scale(df[, existing_vars, drop = FALSE]), na.rm = TRUE))
}

# Create short-term and long-term composites
for (comp_name in names(table2_composites)) {
  vars <- table2_composites[[comp_name]]
  
  # Short-term (try different suffixes)
  for (suffix in c("stav", "st", "e")) {
    st_result <- compute_composite(df, vars, suffix)
    if (!all(is.na(st_result))) {
      df[[paste0(comp_name, "_st")]] <- st_result
      cat(sprintf("✓ Created %s_st using suffix _%s\n", comp_name, suffix))
      break
    }
  }
  
  # Long-term (try different suffixes) 
  for (suffix in c("ltav", "lt", "e")) {
    lt_result <- compute_composite(df, vars, suffix)
    if (!all(is.na(lt_result))) {
      df[[paste0(comp_name, "_lt")]] <- lt_result
      cat(sprintf("✓ Created %s_lt using suffix _%s\n", comp_name, suffix))
      break
    }
  }
}

# -------------------------------
# 6. Run regressions
# -------------------------------
cat("\n=== RUNNING REGRESSIONS ===\n")

results <- list()
available_base <- base_covs[base_covs %in% names(df)]

for (comp_name in names(table2_composites)) {
  
  # Short-term regression
  st_var <- paste0(comp_name, "_st")
  if (st_var %in% names(df)) {
    
    cat(sprintf("Running short-term regression for %s\n", comp_name))
    
    # Filter data
    reg_data_st <- df %>% 
      filter(round == round_st, unfound_wave == 0) %>%
      select(all_of(c(st_var, treatment_vars, available_base, "control"))) %>%
      filter(complete.cases(.))
    
    if (nrow(reg_data_st) > 50) {
      formula_str <- paste(st_var, "~", 
                           paste(treatment_vars, collapse = " + "), "+",
                           paste(available_base, collapse = " + "))
      
      tryCatch({
        reg_st <- lm(as.formula(formula_str), data = reg_data_st)
        
        # Get robust SEs if available
        if (requireNamespace("sandwich", quietly = TRUE)) {
          vcov_robust <- sandwich::vcovHC(reg_st, type = "HC1")
          se_robust <- sqrt(diag(vcov_robust))
          
          tidy_reg_st <- data.frame(
            term = names(coef(reg_st)),
            estimate = coef(reg_st),
            std.error = se_robust,
            stringsAsFactors = FALSE
          )
          tidy_reg_st$p.value <- 2 * pt(abs(tidy_reg_st$estimate / tidy_reg_st$std.error), 
                                        df = reg_st$df.residual, lower.tail = FALSE)
        } else {
          tidy_reg_st <- broom::tidy(reg_st)
        }
        
        # Add control mean
        control_mean_st <- reg_data_st %>%
          filter(control == 1) %>%
          summarise(mean = mean(.data[[st_var]], na.rm = TRUE)) %>%
          pull(mean)
        
        tidy_reg_st$control_mean <- control_mean_st
        tidy_reg_st$n_obs <- nrow(reg_data_st)
        
        results[[paste0(comp_name, "_st")]] <- tidy_reg_st
        cat(sprintf("✓ Short-term regression successful, N = %d\n", nrow(reg_data_st)))
        
      }, error = function(e) {
        cat(sprintf("✗ Short-term regression failed: %s\n", e$message))
      })
    }
  }
  
  # Long-term regression
  lt_var <- paste0(comp_name, "_lt")
  if (lt_var %in% names(df)) {
    
    cat(sprintf("Running long-term regression for %s\n", comp_name))
    
    # Filter data  
    reg_data_lt <- df %>% 
      filter(round == round_lt, unfound_wave == 0) %>%
      select(all_of(c(lt_var, treatment_vars, available_base, "control"))) %>%
      filter(complete.cases(.))
    
    if (nrow(reg_data_lt) > 50) {
      formula_str <- paste(lt_var, "~", 
                           paste(treatment_vars, collapse = " + "), "+",
                           paste(available_base, collapse = " + "))
      
      tryCatch({
        reg_lt <- lm(as.formula(formula_str), data = reg_data_lt)
        
        # Get robust SEs if available
        if (requireNamespace("sandwich", quietly = TRUE)) {
          vcov_robust <- sandwich::vcovHC(reg_lt, type = "HC1")
          se_robust <- sqrt(diag(vcov_robust))
          
          tidy_reg_lt <- data.frame(
            term = names(coef(reg_lt)),
            estimate = coef(reg_lt),
            std.error = se_robust,
            stringsAsFactors = FALSE
          )
          tidy_reg_lt$p.value <- 2 * pt(abs(tidy_reg_lt$estimate / tidy_reg_lt$std.error), 
                                        df = reg_lt$df.residual, lower.tail = FALSE)
        } else {
          tidy_reg_lt <- broom::tidy(reg_lt)
        }
        
        # Add control mean
        control_mean_lt <- reg_data_lt %>%
          filter(control == 1) %>%
          summarise(mean = mean(.data[[lt_var]], na.rm = TRUE)) %>%
          pull(mean)
        
        tidy_reg_lt$control_mean <- control_mean_lt
        tidy_reg_lt$n_obs <- nrow(reg_data_lt)
        
        results[[paste0(comp_name, "_lt")]] <- tidy_reg_lt
        cat(sprintf("✓ Long-term regression successful, N = %d\n", nrow(reg_data_lt)))
        
      }, error = function(e) {
        cat(sprintf("✗ Long-term regression failed: %s\n", e$message))
      })
    }
  }
}

# ===============================
# Table 2 — Program Impacts on Antisocial Behaviors
# Stata-style header
# ===============================

library(kableExtra)

# Ensure final_table has 14 columns
colnames(final_table) <- c(
  "Outcome",       # Outcome
  "Control",       # Control mean
  "ITT",     # TO_ITT
  "SE",      # TO_SE
  "p-value Unadj.", # TO_p_unadj
  "p-value Adj.",   # TO_p_adj
  "ITT",        # CO_ITT
  "SE",         # CO_SE
  "p-value Unadj.",    # CO_p_unadj
  "p-value Adj.",      # CO_p_adj
  "ITT",             # B_ITT
  "SE",              # B_SE
  "p-value Unadj.",  # B_p_unadj
  "p-value Adj."     # B_p_adj
)

# Top header (umbrella)
top_header <- c(
  " " = 2,            # Outcome + Control
  "Therapy only" = 4,
  "Cash only" = 4,
  "Both" = 4
)

# Bottom header (metrics under umbrella)
bottom_header <- c(
  " " = 2,            # Outcome + Control
  "ITT" = 1, "SE" = 1, "Unadj." = 1, "Adj." = 1,  # Therapy only
  "ITT" = 1, "SE" = 1, "Unadj." = 1, "Adj." = 1,  # Cash only
  "ITT" = 1, "SE" = 1, "Unadj." = 1, "Adj." = 1   # Both
)

# Render table
kbl(final_table,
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
