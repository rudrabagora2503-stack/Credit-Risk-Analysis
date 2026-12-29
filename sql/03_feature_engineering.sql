CREATE OR ALTER VIEW featured_loans AS
SELECT
*,
case 
when person_age < 25 then 'Under 25'
when person_age between 25 and 34 then '25-34'
when person_age between 35 and 44 then '35-44'
when person_age between 45 and 54 then '45-54'
when person_age is null then 'Unknown'
else '55+'
end as age_group,
case 
when person_income<25000 then 'Low Income'
when person_income between 25000 and 49999 then 'Lower Middle'
when person_income between 50000 and 99999 then 'Middle Income'
when person_income between 100000 and 199999 then 'Upper Middle'
when person_income>=200000 then 'High Income'
end as annual_income_brackets,
case 
	when person_emp_length < 1 then 'Less than 1 Year'
	when person_emp_length between 1 and 4 then '1-4 Years'
	when person_emp_length between 5 and 9 then '5-9 Years'
	when person_emp_length between 10 and 19 then '10-19 Years'
	when person_emp_length >= 20  then '20+ Years'
	when person_emp_length is null then 'Unknown'
end as employment_tenure_groups,
CASE
    WHEN calculated_loan_to_income IS NULL THEN 'Unknown'
    WHEN calculated_loan_to_income < 0.10 THEN 'Below 10%'
    WHEN calculated_loan_to_income < 0.20 THEN '10%-<20%'
    WHEN calculated_loan_to_income < 0.30 THEN '20%-<30%'
    WHEN calculated_loan_to_income < 0.40 THEN '30%-<40%'
    ELSE '40%+'
END AS loan_income_ratio_bands,
case
	when loan_int_rate < 8 then 'Below 8%'
	when loan_int_rate between 8 and 12 then '8%-12%'
	when loan_int_rate between 12.01 and 16 then '12.01%-16%'
	when loan_int_rate between 16.01 and 20 then '16.01%-20%'
	when loan_int_rate > 20 then '20%+'
end as interest_rate_bands,

case 
	when loan_amt < 5000 then 'Small'
	when loan_amt between 5000 and 9999 then 'Medium'
	when loan_amt between 10000 and 19999 then 'Large'
	when loan_amt >=20000 then 'Very Large'
end as loan_amount_brackets
FROM cleaned_loans;






/*
SELECT
    COUNT(*) AS total_records,
    COUNT(*) - COUNT(age_group) AS missing_age_group,
    COUNT(*) - COUNT(annual_income_brackets) AS missing_income,
    COUNT(*) - COUNT(employment_tenure_groups) AS missing_tenure,
    COUNT(*) - COUNT(loan_income_ratio_bands) AS missing_ratio,
    COUNT(*) - COUNT(interest_rate_bands) AS missing_interest,
    COUNT(*) - COUNT(loan_amount_brackets) AS missing_amount
FROM featured_loans;*/
