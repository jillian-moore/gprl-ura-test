# Data Cleaning Task ----

# libraries ----
library(haven)
library(dplyr)
library(tidyr)

# load data ----
styl_final <- read_dta("rep_pack/data/STYL_Final.dta")

# examine ----
# styl_final |>
#   distinct(round)

# The dataset is currently not in a pure long format. It has mixed data structures that violated the key principle of long format, i.e. one observation per row.
# Each row mixed different time periods (_b, _e, _st, _lt), contained redundant info, and many cells were NA because not all measurement types applied to all rounds.
# Each row now has unique identification: partid + round + measurement_type, all measurement variables without suffixes (from _b, _e, _st, _lt) time-invariant variables (treatment, demographics, etc.), and proper missing data where measurements weren't taken.

# make everything character ----
convert_to_char <- function(df) {
  df |>
    mutate(across(-c(partid, round, measurement_type), as.character))
}

# find non-suffix variables ----
non_suffix_vars <- styl_final |>
  select(-partid, -round) |>
  select(-ends_with("_b"), -ends_with("_e"), -ends_with("_st"), -ends_with("_lt")) |>
  names()

# get non-suffix dataa
non_suffix_data <- styl_final |>
  select(partid, all_of(non_suffix_vars)) |>
  distinct()

# handle measurement type ----
# handle baseline data
baseline_data <- styl_final |>
  select(partid, ends_with("_b")) |>
  distinct() |>
  rename_with(~ gsub("_b$", "", .x), ends_with("_b")) |>
  mutate(measurement_type = "baseline", round = NA) |>
  left_join(non_suffix_data, by = "partid")

# handle endline data
endline_data <- styl_final |>
  select(partid, round, ends_with("_e")) |>
  rename_with(~ gsub("_e$", "", .x), ends_with("_e")) |>
  mutate(measurement_type = "endline") |>
  left_join(non_suffix_data, by = "partid")

# handle short-term data
shortterm_data <- styl_final |>
  filter(round %in% c(1, 2)) |>
  select(partid, round, ends_with("_st")) |>
  rename_with(~ gsub("_st$", "", .x), ends_with("_st")) |>
  mutate(measurement_type = "short_term") |>
  left_join(non_suffix_data, by = "partid")

# handle long-term data 
longterm_data <- styl_final |>
  filter(round %in% c(5, 6)) |>
  select(partid, round, ends_with("_lt")) |>
  rename_with(~ gsub("_lt$", "", .x), ends_with("_lt")) |>
  mutate(measurement_type = "long_term") |>
  left_join(non_suffix_data, by = "partid")

# combine everything ----
# all possible column names
all_vars <- unique(c(
  names(baseline_data),
  names(endline_data), 
  names(shortterm_data),
  names(longterm_data)
)) 
all_vars <- setdiff(all_vars, c("partid", "round", "measurement_type"))

# add missing columns to each dataset
add_missing_cols <- function(df, all_vars) {
  missing_vars <- setdiff(all_vars, names(df))
  df[missing_vars] <- NA
  return(df)
}

baseline_data <- add_missing_cols(baseline_data, all_vars)
endline_data <- add_missing_cols(endline_data, all_vars)
shortterm_data <- add_missing_cols(shortterm_data, all_vars)
longterm_data <- add_missing_cols(longterm_data, all_vars)

# convert to character in case and combine all datasets
pure_long <- bind_rows(
  convert_to_char(baseline_data),
  convert_to_char(endline_data),
  convert_to_char(shortterm_data), 
  convert_to_char(longterm_data)
) |>
  arrange(partid, round, measurement_type) |>
  # remove redundant variables if they exist
  select(-starts_with("surveyed")) |>
  select(-matches("_r[1-6]$"))

# check the structure
pure_long |> 
  count(measurement_type, round, sort = TRUE)







# # debugging ----
# 
# # identify suffix groups ----
# baseline   <- styl_final |> select(partid, round, ends_with("_b"))
# short_term <- styl_final |> select(partid, round, ends_with("_st"))
# long_term  <- styl_final |> select(partid, round, ends_with("_lt"))
# endline    <- styl_final |> select(partid, round, ends_with("_e"))
# 
# # convert all to character, remove suffixes ----
# to_char <- function(df) {
#   df |>
#     mutate(across(-c(partid, round), as.character)) |>
#     rename_with(~ gsub("(_b|_st|_lt|_e)$", "", .x))
# }
# 
# # apply fxn ----
# baseline <- to_char(baseline)
# short_term <- to_char(short_term)
# long_term <- to_char(long_term)
# endline <- to_char(endline)
# 
# # bind everything together ----
# pure_long <- bind_rows(baseline, short_term, long_term, endline) |>
#   arrange(partid, round) |> 
#   # surveyed_p*_r* are redundant once pivoted
#   select(-starts_with("surveyed")) |> 
#   select(-matches("_r[1-6]$"))
# 
# head(pure_long)
# 
# 
# 
# # try again ----
# # laod data ----
# styl_final <- read_dta("rep_pack/data/STYL_Final.dta")
# 
# # make everything character ----
# convert_to_char <- function(df) {
#   df |>
#     mutate(across(-c(partid, round, measurement_type), as.character))
# }
# 
# # find non-suffix variables ----
# non_suffix_vars <- styl_final |>
#   select(-partid, -round) |>
#   select(-ends_with("_b"), -ends_with("_e"), -ends_with("_st"), -ends_with("_lt")) |>
#   names()
# 
# # get non-suffix dataa
# non_suffix_data <- styl_final |>
#   select(partid, all_of(non_suffix_vars)) |>
#   distinct()
# 
# # handle measurement type ----
# # handle baseline data
# baseline_data <- styl_final |>
#   select(partid, ends_with("_b")) |>
#   distinct() |>
#   rename_with(~ gsub("_b$", "", .x), ends_with("_b")) |>
#   mutate(measurement_type = "baseline", round = NA) |>
#   left_join(non_suffix_data, by = "partid")
# 
# # handle endline data
# endline_data <- styl_final |>
#   select(partid, round, ends_with("_e")) |>
#   rename_with(~ gsub("_e$", "", .x), ends_with("_e")) |>
#   mutate(measurement_type = "endline") |>
#   left_join(non_suffix_data, by = "partid")
# 
# # handle short-term data
# shortterm_data <- styl_final |>
#   filter(round %in% c(1, 2)) |>
#   select(partid, round, ends_with("_st")) |>
#   rename_with(~ gsub("_st$", "", .x), ends_with("_st")) |>
#   mutate(measurement_type = "short_term") |>
#   left_join(non_suffix_data, by = "partid")
# 
# # handle long-term data 
# longterm_data <- styl_final |>
#   filter(round %in% c(5, 6)) |>
#   select(partid, round, ends_with("_lt")) |>
#   rename_with(~ gsub("_lt$", "", .x), ends_with("_lt")) |>
#   mutate(measurement_type = "long_term") |>
#   left_join(non_suffix_data, by = "partid")
# 
# # combine everything ----
# # all possible column names
# all_vars <- unique(c(
#   names(baseline_data),
#   names(endline_data), 
#   names(shortterm_data),
#   names(longterm_data)
# )) 
# all_vars <- setdiff(all_vars, c("partid", "round", "measurement_type"))
# 
# # add missing columns to each dataset
# add_missing_cols <- function(df, all_vars) {
#   missing_vars <- setdiff(all_vars, names(df))
#   df[missing_vars] <- NA
#   return(df)
# }
# 
# baseline_data <- add_missing_cols(baseline_data, all_vars)
# endline_data <- add_missing_cols(endline_data, all_vars)
# shortterm_data <- add_missing_cols(shortterm_data, all_vars)
# longterm_data <- add_missing_cols(longterm_data, all_vars)
# 
# # convert to character in case and combine all datasets
# pure_long <- bind_rows(
#   convert_to_char(baseline_data),
#   convert_to_char(endline_data),
#   convert_to_char(shortterm_data), 
#   convert_to_char(longterm_data)
# ) |>
#   arrange(partid, round, measurement_type) |>
#   # remove redundant variables if they exist
#   select(-starts_with("surveyed")) |>
#   select(-matches("_r[1-6]$"))
# 
# # check the structure
# pure_long |> 
#   count(measurement_type, round, sort = TRUE)