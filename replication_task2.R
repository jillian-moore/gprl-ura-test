# Replication Task 2 ----

# load packages ----
library(dplyr)
library(haven)
library(broom)
library(tidyr)
library(knitr)
library(stringr)
library(kableExtra)
library(tinytex)

# load data ----
df <- read_dta("rep_pack/data/STYL_Final.dta")

# define treatments ----
round_st <- 1
round_lt <- 5
treatment_vars <- c("tpassonly", "cashassonly", "tpcashass")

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

# outcome composites ----
table2_composites <- list(
  fam_asb = c("drugssellever", "stealnb", "disputes_all_z", "carryweapon", "arrested", "asbhostilstd", "domabuse_z"),
  drugssellever = "drugssellever",  
  stealnb = "stealnb",              
  disputes_all_z = "disputes_all_z", 
  carryweapon = "carryweapon",       
  arrested = "arrested",           
  asbhostilstd = "asbhostilstd",   
  domabuse_z = "domabuse_z"        
)

# labels ----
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

# composite creation function ----
compute_composite <- function(df, vars, suffix = "") {
  vars_with_suffix <- if (suffix != "") paste0(vars, "_", suffix) else vars
  existing_vars <- vars_with_suffix[vars_with_suffix %in% names(df)]
  if (length(existing_vars) == 0) return(rep(NA_real_, nrow(df)))
  if (length(existing_vars) == 1) return(df[[existing_vars[1]]])
  rowMeans(scale(df[, existing_vars, drop = FALSE]), na.rm = TRUE)
}

# create short-term and long-term composites ----
for (comp_name in names(table2_composites)) {
  vars <- table2_composites[[comp_name]]
  
  # short-term
  for (suffix in c("stav", "st", "e")) {
    st_result <- compute_composite(df, vars, suffix)
    if (!all(is.na(st_result))) {
      df[[paste0(comp_name, "_st")]] <- st_result
      cat(sprintf("✓ Created %s_st using suffix _%s\n", comp_name, suffix))
      break
    }
  }
  
  # long-term
  for (suffix in c("ltav", "lt", "e")) {
    lt_result <- compute_composite(df, vars, suffix)
    if (!all(is.na(lt_result))) {
      df[[paste0(comp_name, "_lt")]] <- lt_result
      cat(sprintf("✓ Created %s_lt using suffix _%s\n", comp_name, suffix))
      break
    }
  }
}

# run regressions ----
# i did add a detailed check here
cat("\n=== RUNNING REGRESSIONS ===\n")

results <- list()
available_base <- base_covs[base_covs %in% names(df)]

for (comp_name in names(table2_composites)) {
  
  # short-term regression
  st_var <- paste0(comp_name, "_st")
  if (st_var %in% names(df)) {
    cat(sprintf("Running short-term regression for %s\n", comp_name))
    
    reg_data_st <- df %>% 
      filter(round == round_st, unfound_wave == 0) %>%
      select(all_of(c(st_var, treatment_vars, available_base, "control"))) %>%
      filter(complete.cases(.))
    
    if (nrow(reg_data_st) > 50) {
      formula_str <- paste(st_var, "~", paste(treatment_vars, collapse = " + "), "+", paste(available_base, collapse = " + "))
      
      tryCatch({
        reg_st <- lm(as.formula(formula_str), data = reg_data_st)
        
        # robust SEs
        if (requireNamespace("sandwich", quietly = TRUE)) {
          vcov_robust <- sandwich::vcovHC(reg_st, type = "HC1")
          se_robust <- sqrt(diag(vcov_robust))
          tidy_reg_st <- data.frame(
            term = names(coef(reg_st)),
            estimate = coef(reg_st),
            std.error = se_robust,
            stringsAsFactors = FALSE
          )
          tidy_reg_st$p.value <- 2 * pt(abs(tidy_reg_st$estimate / tidy_reg_st$std.error), df = reg_st$df.residual, lower.tail = FALSE)
        } else {
          tidy_reg_st <- broom::tidy(reg_st)
        }
        
        # control mean
        tidy_reg_st$control_mean <- mean(reg_data_st[[st_var]][reg_data_st$control == 1], na.rm = TRUE)
        tidy_reg_st$n_obs <- nrow(reg_data_st)
        
        results[[paste0(comp_name, "_st")]] <- tidy_reg_st
        cat(sprintf("✓ Short-term regression successful, N = %d\n", nrow(reg_data_st)))
      }, error = function(e) {
        cat(sprintf("✗ Short-term regression failed: %s\n", e$message))
      })
    }
  }
  
  # long-term regression
  lt_var <- paste0(comp_name, "_lt")
  if (lt_var %in% names(df)) {
    cat(sprintf("Running long-term regression for %s\n", comp_name))
    
    reg_data_lt <- df %>% 
      filter(round == round_lt, unfound_wave == 0) %>%
      select(all_of(c(lt_var, treatment_vars, available_base, "control"))) %>%
      filter(complete.cases(.))
    
    if (nrow(reg_data_lt) > 50) {
      formula_str <- paste(lt_var, "~", paste(treatment_vars, collapse = " + "), "+", paste(available_base, collapse = " + "))
      
      tryCatch({
        reg_lt <- lm(as.formula(formula_str), data = reg_data_lt)
        
        if (requireNamespace("sandwich", quietly = TRUE)) {
          vcov_robust <- sandwich::vcovHC(reg_lt, type = "HC1")
          se_robust <- sqrt(diag(vcov_robust))
          tidy_reg_lt <- data.frame(
            term = names(coef(reg_lt)),
            estimate = coef(reg_lt),
            std.error = se_robust,
            stringsAsFactors = FALSE
          )
          tidy_reg_lt$p.value <- 2 * pt(abs(tidy_reg_lt$estimate / tidy_reg_lt$std.error), df = reg_lt$df.residual, lower.tail = FALSE)
        } else {
          tidy_reg_lt <- broom::tidy(reg_lt)
        }
        
        tidy_reg_lt$control_mean <- mean(reg_data_lt[[lt_var]][reg_data_lt$control == 1], na.rm = TRUE)
        tidy_reg_lt$n_obs <- nrow(reg_data_lt)
        
        results[[paste0(comp_name, "_lt")]] <- tidy_reg_lt
        cat(sprintf("✓ Long-term regression successful, N = %d\n", nrow(reg_data_lt)))
      }, error = function(e) {
        cat(sprintf("✗ Long-term regression failed: %s\n", e$message))
      })
    }
  }
}

# combine all regression results into one final_table ----
final_table <- lapply(names(results), function(name) {
  df <- results[[name]]
  
  # single row per regression (term-level rows collapsed)
  tp <- df[df$term == "tpassonly", ]
  ca <- df[df$term == "cashassonly", ]
  bo <- df[df$term == "tpcashass", ]
  
  data.frame(
    Outcome = name,
    Control = if(!is.null(df$control_mean)) df$control_mean[1] else NA,
    
    ITT_TP = if(nrow(tp)) tp$estimate else NA,
    SE_TP  = if(nrow(tp)) tp$std.error else NA,
    p_Unadj_TP = if(nrow(tp)) tp$p.value else NA,
    p_Adj_TP   = NA,  # placeholder if you don't have adjusted p
    
    ITT_CA = if(nrow(ca)) ca$estimate else NA,
    SE_CA  = if(nrow(ca)) ca$std.error else NA,
    p_Unadj_CA = if(nrow(ca)) ca$p.value else NA,
    p_Adj_CA   = NA,
    
    ITT_BO = if(nrow(bo)) bo$estimate else NA,
    SE_BO  = if(nrow(bo)) bo$std.error else NA,
    p_Unadj_BO = if(nrow(bo)) bo$p.value else NA,
    p_Adj_BO   = NA,
    
    stringsAsFactors = FALSE
  )
}) |> bind_rows()

# styling the table headers ----
colnames(final_table) <- c(
  "Outcome",       # Outcome
  "Control",       # Control mean
  "ITT",           # TO_ITT
  "SE",            # TO_SE
  "p-value Unadj.", # TO_p_unadj
  "p-value Adj.",   # TO_p_adj
  "ITT",           # CO_ITT
  "SE",            # CO_SE
  "p-value Unadj.", # CO_p_unadj
  "p-value Adj.",   # CO_p_adj
  "ITT",           # B_ITT
  "SE",            # B_SE
  "p-value Unadj.", # B_p_unadj
  "p-value Adj."    # B_p_adj
)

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

# render table ----
# render table and assign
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

# export ----
kableExtra::save_kable(table2_kbl, "Table2_Baseline.html")



