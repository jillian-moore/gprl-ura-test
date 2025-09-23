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

### Table 1

### Table 2