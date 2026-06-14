-- ================================================
-- 02_data_loading.sql
-- AML Project : Data Loading & Cleaning
-- Author: Dhiraj
-- ================================================

USE aml_project;

-- 1. Load raw CSV into staging table
LOAD DATA LOCAL INFILE 'C:/Users/DHIRAJ/OneDrive/Desktop/AML Project/DataSet/paysim.csv'
INTO TABLE stg_transactions
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(step, type, amount, nameOrig, oldbalanceOrg, newbalanceOrig, 
 nameDest, oldbalanceDest, newbalanceDest, isFraud, isFlaggedFraud);

-- 2. Verify row count
SELECT COUNT(*) FROM stg_transactions;

-- 3. Transaction type distribution
SELECT type, COUNT(*) as count, 
       ROUND(SUM(amount),2) as total_amount
FROM stg_transactions
GROUP BY type
ORDER BY count DESC;

-- 4. Fraud distribution
SELECT is_fraud, COUNT(*) as count
FROM stg_transactions
GROUP BY is_fraud;

-- 5. Null check
SELECT 
    SUM(CASE WHEN amount IS NULL THEN 1 ELSE 0 END) AS null_amount,
    SUM(CASE WHEN nameOrig IS NULL THEN 1 ELSE 0 END) AS null_customer,
    SUM(CASE WHEN type IS NULL THEN 1 ELSE 0 END) AS null_type
FROM stg_transactions;