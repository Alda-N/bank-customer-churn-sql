-- ================================================
-- Project  : Bank Customer Churn Analysis
-- Database : MySQL
-- Data     : Kaggle - Bank Customer Churn Dataset
-- Author   : Alda N
-- Date     : 2026
-- ================================================

CREATE DATABASE IF NOT EXISTS bank_churn;
USE bank_churn;


-- DATA CHECK

-- Check total rows to make sure everything imported right
SELECT COUNT(*) AS total_customers
FROM churn_modelling;

-- Quick look at the first 10 rows
SELECT *
FROM churn_modelling
LIMIT 10;

-- See the breakdown of how many people stayed vs left
SELECT
    CASE exited 
        WHEN 0 THEN 'Stayed'
        WHEN 1 THEN 'Churned'
    END AS customer_status,
    COUNT(*) AS total_customers
FROM churn_modelling
GROUP BY exited;


-- BASELINE METRICS

-- Look at average age, balance, and credit score for churned vs active customers
SELECT
    CASE exited
        WHEN 0 THEN 'Stayed'
        WHEN 1 THEN 'Churned'
    END AS customer_status,
    COUNT(*) AS total_customers,
    AVG(age) AS avg_age,
    AVG(balance) AS avg_balance,
    AVG(creditscore) AS avg_credit_score
FROM churn_modelling
GROUP BY exited;


-- DEMOGRAPHICS & GEOGRAPHY

-- Break down customers into age buckets
SELECT
    CASE
        WHEN age BETWEEN 18 AND 30 THEN 'Young'
        WHEN age BETWEEN 31 AND 45 THEN 'Mid Age'
        WHEN age BETWEEN 46 AND 60 THEN 'Senior'
        ELSE 'Elder'
    END AS age_group,
    COUNT(*) AS total_customers,
    SUM(exited) AS total_churned
FROM churn_modelling
GROUP BY age_group
ORDER BY age_group;

-- Calculate the actual churn rate percentage for each age group
SELECT
    CASE
        WHEN age BETWEEN 18 AND 30 THEN 'Young'
        WHEN age BETWEEN 31 AND 45 THEN 'Mid Age'
        WHEN age BETWEEN 46 AND 60 THEN 'Senior'
        ELSE 'Elder'
    END AS age_group,
    COUNT(*) AS total_customers,
    SUM(exited) AS total_churned,
    ROUND(SUM(exited) / COUNT(*) * 100, 2) AS churn_rate_pct
FROM churn_modelling
GROUP BY age_group
ORDER BY churn_rate_pct DESC;

-- Churn rate by country
SELECT
    geography,
    COUNT(*) AS total_customers,
    SUM(exited) AS total_churned,
    ROUND(SUM(exited) / COUNT(*) * 100, 2) AS churn_rate_pct
FROM churn_modelling
GROUP BY geography
ORDER BY churn_rate_pct DESC;

-- Churn rate by country and gender combined
SELECT
    geography,
    gender,
    COUNT(*) AS total_customers,
    SUM(exited) AS total_churned,
    ROUND(SUM(exited) / COUNT(*) * 100, 2) AS churn_rate_pct
FROM churn_modelling
GROUP BY geography, gender
ORDER BY geography, churn_rate_pct DESC;


-- DEEPER DIVES (CTEs)

-- Filter countries where the churn rate is over 20%
WITH churn_by_country AS (
    SELECT 
        geography, 
        ROUND(SUM(exited) / COUNT(*) * 100, 2) AS churn_rate_pct
    FROM churn_modelling
    GROUP BY geography
)
SELECT *
FROM churn_by_country
WHERE churn_rate_pct > 20;

-- Look specifically at churned customers with high balances (> 100k)
WITH high_value_churners AS (
    SELECT *
    FROM churn_modelling
    WHERE exited = 1        
      AND balance > 100000   
)
SELECT *
FROM high_value_churners;

-- See which product counts have the worst churn rates
WITH product_churn AS (
    SELECT
        numofproducts,
        COUNT(*) AS total_customers,
        SUM(exited) AS total_churned,
        ROUND(SUM(exited) / COUNT(*) * 100, 2) AS churn_rate_pct
    FROM churn_modelling
    GROUP BY numofproducts
)
SELECT *
FROM product_churn
ORDER BY churn_rate_pct DESC;


-- CREATING VIEWS FOR REPORTING/DASHBOARDS

-- View: Age group breakdown
CREATE OR REPLACE VIEW vw_churn_by_age AS
SELECT
    CASE
        WHEN age BETWEEN 18 AND 30 THEN 'Young'
        WHEN age BETWEEN 31 AND 45 THEN 'Mid Age'
        WHEN age BETWEEN 46 AND 60 THEN 'Senior'
        ELSE 'Elder'
    END AS age_group,
    COUNT(*) AS total_customers,
    SUM(exited) AS total_churned,
    ROUND(SUM(exited) / COUNT(*) * 100, 2) AS churn_rate_pct
FROM churn_modelling
GROUP BY age_group
ORDER BY churn_rate_pct DESC;

-- View: Country breakdown
CREATE OR REPLACE VIEW vw_churn_by_geography AS
SELECT
    geography,
    COUNT(*) AS total_customers,
    SUM(exited) AS total_churned,
    ROUND(SUM(exited) / COUNT(*) * 100, 2) AS churn_rate_pct
FROM churn_modelling
GROUP BY geography
ORDER BY churn_rate_pct DESC;

-- View: Product count breakdown
CREATE OR REPLACE VIEW vw_churn_by_products AS
SELECT
    numofproducts,
    COUNT(*) AS total_customers,
    SUM(exited) AS total_churned,
    ROUND(SUM(exited) / COUNT(*) * 100, 2) AS churn_rate_pct
FROM churn_modelling
GROUP BY numofproducts
ORDER BY churn_rate_pct DESC;
