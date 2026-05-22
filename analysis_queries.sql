-- Total beneficiaries
SELECT COUNT(*) FROM beneficiaries;

-- Fraud analysis
SELECT district,
       COUNT(*) AS total_users,
       SUM(CASE WHEN fraud_flag='YES' THEN 1 ELSE 0 END) AS fraud_cases
FROM beneficiaries
GROUP BY district;

-- Scheme utilization
SELECT
    s.scheme_name,
    SUM(f.amount) AS spent,
    s.yearly_budget,
    (SUM(f.amount)/s.yearly_budget)*100 AS utilization_percent
FROM fact_payments f
JOIN dim_schemes s
ON f.scheme_id = s.scheme_id
GROUP BY s.scheme_name, s.yearly_budget;