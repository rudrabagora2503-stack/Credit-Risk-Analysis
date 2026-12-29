-- Run in SSMS after creating CreditRiskAnalysis.
-- Update the CSV path below if needed. SQL Server must be able to read it.
-- Create raw loans table

IF OBJECT_ID('raw_loans', 'U') IS NOT NULL
    DROP TABLE raw_loans;

CREATE TABLE raw_loans
(
    person_age INT,
    person_income INT,
    person_home_ownership VARCHAR(50),
    person_emp_length FLOAT,
    loan_intent VARCHAR(50),
    loan_grade VARCHAR(20),
    loan_amt INT,
    loan_int_rate FLOAT,
    loan_status VARCHAR(25),
    loan_percent_income FLOAT,
    cb_person_default_on_file VARCHAR(25),
    cb_person_cred_hist_length INT
);

-- Import raw dataset

BULK INSERT raw_loans
FROM 'D:\Mission JAN\Credit-Risk-Analysis\data\raw\credit_risk_dataset.csv'
WITH
(
    FIRSTROW = 2,
    FIELDTERMINATOR = ','
);

-- Verify imported data

SELECT * FROM raw_loans;
