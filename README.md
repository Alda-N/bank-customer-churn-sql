# Bank Customer Churn Analysis (SQL)

A data analysis project using MySQL to identify key drivers behind bank customer turnover.

## Project Objective
The goal of this project is to analyze a bank's customer data to understand why customers are leaving (churning). By segmenting the data by age, geography, account balances, and product usage, I wanted to pinpoint which customer groups are at the highest risk.

## Dataset
* **Source:** Kaggle (Bank Customer Churn Dataset)
* **Features Used:** Age, Balance, Credit Score, Geography, Gender, Number of Products, and Exited Status.

## Key Queries & Analysis
The SQL script (`churn_analysis.sql`) covers:
1. **Data Validation:** Checking total row counts and data distributions.
2. **Profile Comparisons:** Comparing the average age, balance, and credit scores of active vs. churned customers.
3. **Demographic Segmentation:** Breaking down churn rates by age groups, country, and gender.
4. **Product Analysis:** Investigating if the number of products a customer holds correlates with higher attrition.
5. **Reporting Views:** Creating reusable database views for future dashboarding (e.g., Power BI or Tableau).

## How to Use This Repo
1. Import the raw dataset into your MySQL instance.
2. Run `churn_analysis.sql` to build the database, execute the exploratory queries, and generate the reporting views.
