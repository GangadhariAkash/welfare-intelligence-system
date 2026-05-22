CREATE DATABASE IF NOT EXISTS welfare_analytics;
USE welfare_analytics;

DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS schemes;
DROP TABLE IF EXISTS beneficiaries;

CREATE TABLE beneficiaries (
    beneficiary_id INT PRIMARY KEY,
    full_name VARCHAR(100),
    age INT,
    gender VARCHAR(10),
    district VARCHAR(50),
    aadhaar VARCHAR(20)
);

CREATE TABLE schemes (
    scheme_id INT PRIMARY KEY,
    scheme_name VARCHAR(100),
    department VARCHAR(100),
    yearly_budget DECIMAL(12,2)
);

CREATE TABLE payments (
    payment_id INT PRIMARY KEY,
    beneficiary_id INT,
    scheme_id INT,
    amount DECIMAL(10,2),
    payment_date DATE,
    status VARCHAR(20)
);