USE welfare_analytics;

-- 1. Top 5 Beneficiaries by Total Amount

SELECT
    b.full_name,
    b.district,
    SUM(p.amount) AS total_received
FROM beneficiaries b
JOIN payments p
ON b.beneficiary_id = p.beneficiary_id
GROUP BY b.full_name, b.district
ORDER BY total_received DESC
LIMIT 5;

-- 2. Scheme Performance Analysis

SELECT
    s.scheme_name,
    COUNT(DISTINCT p.beneficiary_id) AS beneficiaries_served,
    SUM(p.amount) AS total_distributed,
    AVG(p.amount) AS avg_payment
FROM schemes s
JOIN payments p
ON s.scheme_id = p.scheme_id
GROUP BY s.scheme_name;

-- 3. District-wise Fund Distribution

SELECT
    b.district,
    COUNT(p.payment_id) AS total_transactions,
    SUM(p.amount) AS total_funds,
    AVG(p.amount) AS avg_transaction
FROM beneficiaries b
JOIN payments p
ON b.beneficiary_id = p.beneficiary_id
GROUP BY b.district
ORDER BY total_funds DESC;

-- 4. Failed Payment Analysis

SELECT
    s.scheme_name,
    COUNT(*) AS failed_payments
FROM payments p
JOIN schemes s
ON p.scheme_id = s.scheme_id
WHERE p.status = 'Failed'
GROUP BY s.scheme_name
ORDER BY failed_payments DESC;

-- 5. High Risk Beneficiaries

SELECT
    full_name,
    district,
    age,
    risk_score
FROM beneficiaries
WHERE risk_score >= 40
ORDER BY risk_score DESC;

-- 6. Monthly Transaction Trend

SELECT
    DATE_FORMAT(payment_date,'%Y-%m') AS month,
    COUNT(*) AS total_transactions,
    SUM(amount) AS total_amount
FROM payments
GROUP BY DATE_FORMAT(payment_date,'%Y-%m')
ORDER BY month;

-- 7. Fraud Detection Summary

SELECT
    COUNT(*) AS total_beneficiaries,
    SUM(CASE WHEN fraud_flag='YES' THEN 1 ELSE 0 END) AS fraud_cases,
    AVG(risk_score) AS avg_risk_score
FROM beneficiaries;

-- 8. Budget Utilization Report

SELECT
    s.scheme_name,
    s.yearly_budget,
    SUM(p.amount) AS utilized_amount,
    ROUND((SUM(p.amount)/s.yearly_budget)*100,2) AS utilization_percentage
FROM schemes s
JOIN payments p
ON s.scheme_id = p.scheme_id
GROUP BY s.scheme_name, s.yearly_budget;

-- 9. Beneficiaries Receiving Multiple Payments

SELECT
    beneficiary_id,
    COUNT(payment_id) AS payment_count
FROM payments
GROUP BY beneficiary_id
HAVING COUNT(payment_id) > 2
ORDER BY payment_count DESC;

-- 10. Executive KPI Dashboard

SELECT
    (SELECT COUNT(*) FROM beneficiaries) AS total_beneficiaries,
    (SELECT COUNT(*) FROM payments) AS total_transactions,
    (SELECT SUM(amount) FROM payments) AS total_funds_distributed,
    (SELECT COUNT(*) FROM payments WHERE status='Failed') AS failed_transactions,
    (SELECT AVG(risk_score) FROM beneficiaries) AS avg_risk_score;