create or alter view portfolio_overview as
select
count(*) as total_loans,
sum(loan_amt) as total_loan_amt,
avg(loan_amt) as avg_loan_amt,
sum(case
	when loan_status='1' then 1
	else 0 end) as defaulted_loans,
sum(case
	when loan_status='0' then 1
	else 0 end) as non_defaulted_loans,

cast(100.00*sum(case
	when loan_status='1' then 1
	else 0 end) / count(*) as decimal(10,2)) as default_rate,
sum(case when loan_status='1' then loan_amt
	else 0 end) as defaulted_loan_amt,
avg(loan_int_rate) as avg_interest_rate,

ROUND(avg(CAST(person_income AS DECIMAL(15,2))),2) AS avg_annual_income,
ROUND(avg(calculated_loan_to_income),4) AS avg_loan_income_ratio
from featured_loans







