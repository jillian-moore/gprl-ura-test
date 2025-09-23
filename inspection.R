# Data Cleaning Task ----

# libraries ----
library(haven)
library(dplyr)
library(tidyr)

# The dataset is currently in wide format, because each participant’s repeated measurements (baseline + multiple endline rounds) are spread across different columns.
# We need to convert it to purely long format, where each row is one participant at one survey round. 

# load data ----
data <- read_dta("rep_pack/data/STYL_Final.dta")

# debugging ----

# identify columns ending in suffixes from Instructions.pdf
cols_b <- grep("_b$", names(data), value = TRUE)
cols_e <- grep("_e$", names(data), value = TRUE)
cols_st <- grep("_st$", names(data), value = TRUE)
cols_lt <- grep("_lt$", names(data), value = TRUE)
all_cols <- c(cols_b, cols_e, cols_st, cols_lt)

# convert all to character to debug
data <- data |> 
  mutate(across(all_of(all_cols), as.character))

# rename existing round column
if("round" %in% names(data)) data <- rename(data, original_round = round)

# identify vars that repeat after suffixes removed
repeated_vars <- grep("_b$|_st$|_lt$|_e$", names(data), value = TRUE)

# pivoting ----
# pivot longer
long_data <- data |> 
  pivot_longer(
    cols = all_of(round_vars),
    names_to = c("variable", "round_type"),
    names_pattern = "(.*)_(e|b|st|lt)",
    values_to = "value",
    values_drop_na = TRUE
  ) |> 
  mutate(
    round = case_when(
      round_type == "e" ~ 3, # bc it said 3 week trial?
      round_type == "b"  ~ 0,
      round_type == "st" ~ 1, 
      round_type == "lt" ~ 5
    )
  ) |> 
  select(-round_type) |> 
  pivot_wider(
    names_from = variable,
    values_from = value
  )