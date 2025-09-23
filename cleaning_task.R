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

# The dataset is currently not purely in a format. 
# Although each partid has multiple round entries, the presence of suffixes (_b, _st, _lt, _e) in variable names means the dataset is not purely long yet.
# It's redundant because the round is already indicated in the round column.

# debugging ----

# identify suffix groups ----
baseline   <- styl_final %>% select(partid, round, ends_with("_b"))
short_term <- styl_final %>% select(partid, round, ends_with("_st"))
long_term  <- styl_final %>% select(partid, round, ends_with("_lt"))
endline    <- styl_final %>% select(partid, round, ends_with("_e"))

# convert all to character, remove suffixes ----
to_char <- function(df) {
  df %>%
    mutate(across(-c(partid, round), as.character)) %>%
    rename_with(~ gsub("(_b|_st|_lt|_e)$", "", .x))
}

# apply fxn ----
baseline <- to_char(baseline)
short_term <- to_char(short_term)
long_term <- to_char(long_term)
endline <- to_char(endline)

# bind everything together ----
pure_long <- bind_rows(baseline, short_term, long_term, endline) %>%
  arrange(partid, round) |> 
  # surveyed_p*_r* are redundant once pivoted
  select(-starts_with("surveyed")) |> 
  select(-matches("_r[1-6]$"))

head(pure_long)