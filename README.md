# AML Transaction Monitoring & Suspicious Activity Dashboard

## Project Overview
An end-to-end AML Transaction Monitoring system built using MySQL and Power BI, 
simulating a real bank's FinCrime detection engine on 500,000 financial transactions.

## Business Problem
Financial institutions process millions of transactions daily. Identifying suspicious 
activity manually is impossible at scale. This project builds a rule-based Transaction 
Monitoring system that automatically flags suspicious transactions, scores customer risk, 
and tracks alert lifecycle from detection to SAR filing.

## Tech Stack
- **Database:** MySQL (Docker)
- **BI Tool:** Power BI Desktop
- **Data:** PaySim Synthetic Financial Dataset (Kaggle) — 500K transactions
- **Skills:** SQL, DAX, Data Modelling, AML Typologies, Star Schema

## AML Detection Rules Built
| Rule | Typology | Risk Score |
|---|---|---|
| CTR | Cash Threshold Reporting >$10,000 | 25 |
| Structuring | Multiple transactions same day | 50 |
| Velocity | High frequency transactions | 35 |
| Round Tripping | Funds returned to originator | 75 |
| High Risk Account | Confirmed fraud history | 40 |
| Dormant Account | Inactive account sudden activity | 60 |

## Key Metrics
| Metric | Value |
|---|---|
| Total Transactions | 500,012 |
| Total Alerts Generated | 217,465 |
| Total SAR Filed | 27 |
| Total Escalated | 327 |
| False Positive Rate | 99.84% |
| SAR Conversion Rate | 0.01% |
| High Risk Customers | 10 |
| Total Flagged Amount | $62.4 Billion |
| Avg Case Resolution | 2 Days |

## Database Schema
- `dim_customer` — Customer profiles with risk scoring
- `fact_transactions` — 500K financial transactions
- `aml_alerts` — Alert generation from 6 detection rules
- `alert_disposition` — Case outcomes (SAR/Escalated/No Action)

## Dashboard Pages
1. **Transaction Overview** — Volume, trends, fraud distribution
2. **AML Alert Dashboard** — Rule performance, SAR filing, high risk customers
3. **Customer Risk Intelligence** — Risk tier distribution, scoring validation

## Dashboard Preview
PDF export of dashboard available in `/docs/AML_Dashboard.pdf`

> Note: Power BI .pbix file not included due to size limitations.
> To recreate this dashboard:
> 1. Download PaySim dataset from Kaggle
> 2. Run SQL scripts in order (01 to 05) in MySQL
> 3. Connect Power BI to your local MySQL instance
> 4. Recreate relationships and DAX measures as documented

## SQL Concepts Used
- Subqueries and Correlated Subqueries
- GROUP BY + HAVING for pattern detection
- Self Joins (Round Tripping detection)
- CASE WHEN for risk scoring and risk tiering
- COALESCE for null handling
- UNION ALL for combining results
- aggregate Functions (COUNT, SUM, AVG, MIN, MAX)
- NOT EXISTS (Dormant account detection)
- Date arithmetic (txn_hour, txn_day derivation)
- Modulo and CEIL functions for time conversion

## Key Learnings
- Designed a layered data architecture — Raw → Clean → Semantic
- Translated real AML typologies into SQL detection logic
- Built DAX measures for dynamic KPI calculation
- Understood false positive challenge in real TM operations

## Author
**Dhiraj** | Fraud Risk Analyst | Barclays
- Domain: Credit Card Fraud | AML | FinCrime
- Connect on LinkedIn: [[Your LinkedIn URL](https://www.linkedin.com/in/dhiraj-more-7546461b6)]