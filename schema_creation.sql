-- ================================================
-- AML PROJECT : DATABASE & TABLE CREATION
-- Author: Dhiraj
-- ================================================

CREATE DATABASE IF NOT EXISTS aml_project;
USE aml_project;

-- ================================================
-- STAGING TABLE (raw CSV will load here first)
-- ================================================
CREATE TABLE IF NOT EXISTS stg_transactions (
    step               INT,
    type               VARCHAR(20),
    amount             DECIMAL(18,2),
    nameOrig           VARCHAR(20),
    oldbalanceOrg      DECIMAL(18,2),
    newbalanceOrig     DECIMAL(18,2),
    nameDest           VARCHAR(20),
    oldbalanceDest     DECIMAL(18,2),
    newbalanceDest     DECIMAL(18,2),
    isFraud            TINYINT,
    isFlaggedFraud     TINYINT
);

-- ================================================
-- DIM CUSTOMER
-- ================================================
CREATE TABLE IF NOT EXISTS dim_customer (
    customer_id        VARCHAR(20) PRIMARY KEY,
    account_type       VARCHAR(10),   -- 'C' = Customer, 'M' = Merchant
    risk_score         DECIMAL(5,2) DEFAULT 0,
    risk_tier          VARCHAR(10)    -- Low / Medium / High
);

-- ================================================
-- FACT TRANSACTIONS
-- ================================================
CREATE TABLE IF NOT EXISTS fact_transactions (
    txn_id             BIGINT AUTO_INCREMENT PRIMARY KEY,
    step               INT,
    txn_hour           INT,           -- derived from step
    txn_day            INT,           -- derived from step
    type               VARCHAR(20),
    amount             DECIMAL(18,2),
    customer_id        VARCHAR(20),
    dest_id            VARCHAR(20),
    old_balance_orig   DECIMAL(18,2),
    new_balance_orig   DECIMAL(18,2),
    old_balance_dest   DECIMAL(18,2),
    new_balance_dest   DECIMAL(18,2),
    is_fraud           TINYINT,
    FOREIGN KEY (customer_id) REFERENCES dim_customer(customer_id)
);

-- ================================================
-- AML ALERTS
-- ================================================
CREATE TABLE IF NOT EXISTS aml_alerts (
    alert_id           BIGINT AUTO_INCREMENT PRIMARY KEY,
    customer_id        VARCHAR(20),
    txn_id             BIGINT,
    rule_triggered     VARCHAR(50),   -- e.g. 'CTR', 'STRUCTURING'
    alert_amount       DECIMAL(18,2),
    alert_date         INT,           -- day number
    risk_score         DECIMAL(5,2),
    alert_status       VARCHAR(20) DEFAULT 'OPEN'  -- OPEN / SAR / CLOSED
);

-- ================================================
-- ALERT DISPOSITION
-- ================================================
CREATE TABLE IF NOT EXISTS alert_disposition (
    disposition_id     BIGINT AUTO_INCREMENT PRIMARY KEY,
    alert_id           BIGINT,
    customer_id        VARCHAR(20),
    opened_day         INT,
    closed_day         INT,
    resolution         VARCHAR(30),   -- SAR_FILED / NO_ACTION / ESCALATED
    analyst_notes      VARCHAR(200),
    FOREIGN KEY (alert_id) REFERENCES aml_alerts(alert_id)
);