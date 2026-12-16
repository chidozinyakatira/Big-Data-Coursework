# Big Data Coursework

Four tasks using Hadoop and related tools.

## 1. Revenue by country
**Tools:** Hadoop, MapReduce, R

Total retail sales per country using HDFS and a reducer written in R. The UK made up 85.1% of revenue across 43 country labels.

[Reducer](01-hadoop-revenue/reducer.R) | [Chart](01-hadoop-revenue/Top5_Countries_Sales_Chart.png)

## 2. Product demand tiers
**Tools:** Hive, HiveQL

A Hive macro sorts products into High (10,000 units or more), Medium (2,000 or more) and Low demand.

[Queries](02-hive-demand/demand.sql) | [Report](02-hive-demand/hive_project.pdf)

## 3. Review word frequency
**Tools:** Pig, Hive

Pig removes neutral ratings from Amazon reviews and Hive ranks word counts. The top words are mostly product category labels, which points to a column parsing fault.

[Pig script](03-pig-hive-reviews/filter_reviews_v2.pig) | [Report](03-pig-hive-reviews/Apache_pig_and_hive.pdf)

## 4. Customer churn
**Tools:** PostgreSQL, MADlib

Logistic regression inside the database: 78.73% accuracy against 73.46% from always predicting no churn. It caught 49% of churners.

[Cleaning SQL](04-postgres-churn/clean_churn.sql) | [Report](04-postgres-churn/Postgres_and_madlib.pdf)

## Limitations
- The review word counts should not be read as customer opinion. PigStorage(',') splits on commas inside quoted fields, which likely shifts the columns.
- Churn accuracy comes from 7,043 predictions, with no separate test set shown.
- The repo is incomplete: the mapper, data cleaning script, tokenising step, model training SQL and datasets are not included.

`.sql` files were typed out from report screenshots.
