# Welfare Intelligence System

## Project Overview
The Welfare Intelligence System is an end-to-end MySQL analytics project designed to analyze government welfare schemes, beneficiary payments, fraud detection, and district-level fund distribution.

This project demonstrates SQL analytics, reporting, stored procedures, views, indexing, and data warehousing concepts used in real-world government and financial analytics systems.

---

## Features

- Beneficiary Management
- Welfare Scheme Tracking
- Payment Monitoring
- Fraud Detection Logic
- Risk Score Calculation
- Monthly Reporting
- Executive Dashboard Views
- District Performance Analysis
- Data Warehousing using Fact & Dimension Tables
- Query Optimization using Indexes

---

## Technologies Used

- MySQL
- SQL
- Stored Procedures
- Views
- Indexing
- Analytical Queries

---

## Database Tables

### Main Tables
- beneficiaries
- schemes
- payments

### Data Warehouse Tables
- dim_beneficiaries
- dim_schemes
- dim_date
- fact_payments

---

## Analytics Covered

- Fraud Detection Analysis
- Scheme Utilization Analysis
- District-wise Fund Distribution
- Failed Payment Tracking
- Monthly Welfare Reports
- Executive Summary KPIs
- Beneficiary Risk Analysis

---

## Key KPIs

- Total Beneficiaries
- Total Funds Distributed
- Fraud Cases
- Average Risk Score
- Failed Transactions
- Scheme Utilization %

---

## Stored Procedures

- insert_beneficiaries()
- insert_payments()
- generate_monthly_report()

---

## Views

- vw_welfare_dashboard
- vw_district_performance
- vw_executive_summary

---

## Sample Analytics Query

```sql
SELECT
    s.scheme_name,
    SUM(p.amount) AS total_spent,
    COUNT(DISTINCT p.beneficiary_id) AS users_served
FROM schemes s
JOIN payments p
ON s.scheme_id = p.scheme_id
GROUP BY s.scheme_name;