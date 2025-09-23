# GPRL URA Test

I used this repo to include a complete record of my work, specifically my code for the coding tasks.

-   [output](output/): PDF and HTML outputs for the Screening and Replication tasks
-   [rep-pack](rep-pack/): original replication package from American Economic Review


-   [**`cleaning_task.R`**](cleaning_task.R): Task 5: Data Cleaning
-   [**`replication_task_1.R`**](replication_task_1.R): Task 4: Replication Table 1
-   [**`replication_task_2.R`**](replication_task_2.R): Task 4: Replication Table 2

# Notes on Task 5: Data Cleaning

The dataset is currently not in a pure long format. It has mixed data structures that violated the key principle of long format, i.e. one observation per row. Each row mixed different time periods (_b, _e, _st, _lt), contained redundant info, and many cells were NA because not all measurement types applied to all rounds. 

Now, each row has unique identification: partid + round + measurement_type, all measurement variables without suffixes (from _b, _e, _st, _lt), time-invariant variables (treatment, demographics, etc.), and proper missing data where measurements weren't taken.

# Notes on Task 4: Replication

I do recommend scrolling through my R code if you want a closer look at my attempts!

## Table 1

It's difficult to know why my F-stat and bottom summary statistics aren't accurate (although, they are in the ballpark) without being in the authors' shoes.

Based on my experience with Stata, I think it could have something to do with how dummies are added (or if there's an omitted variable). The individal treatments do actually match!

Another explanation could be sample differences. If some observations were dropped due to missing covariates, and I could have simply missed that line of code or author note.

Finally, rounding and display precision, as well as software differences, could also create minor discrepancies in the numbers. 

## Table 2

Despite trying a few difference methods, I am still working out how the authors got their table. I ran a few different methods, and while some values are very close others have significant error. This table was more difficult to exactly replicate due to unclear (to me, at least) covariate grouping or clustering in the original paper. I did use AI to write some tryCatch wrappers to try and keep track of what I did, but again it was difficult with the composite method.

I elected not to bold the statistically significant values because mine did not match the paper's, for example. Perhaps this has to do with clusters and how the covariates are grouped, or how I cleaned the data based on the suffix. If I missed a variable or two, it could easily significantly affect the whole table. Minor differences in data cleaning or variable suffix selection could cascade and affect multiple entries.

If I took a deeper, more time-intensive dive into the authors' methods, I think I could resolve these discrepancies, however!






