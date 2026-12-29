


--	Income bracket × Loan-to-income ratio
select 
annual_income_brackets,
loan_income_ratio_bands,
count(*) as total_loans,
sum(default_flag) as default_loans,
cast(100.00*sum(default_flag)/count(*)as decimal(5,2)) as default_rate,
sum(loan_amt) as total_loan_amt,
sum(defaulted_loan_amt) as defaulted_loan_amt
from loan_analysis
group by annual_income_brackets,loan_income_ratio_bands



--	Loan grade × Previous default history
select 
loan_grade,
cb_person_default_on_file,
count(*) as total_loans,
sum(default_flag) as default_loans,
cast(100.00*sum(default_flag)/count(*)as decimal(5,2)) as default_rate,
sum(loan_amt) as total_loan_amt,
sum(defaulted_loan_amt) as defaulted_loan_amt
from loan_analysis
group by loan_grade,cb_person_default_on_file



--  employement tenure × home ownership
select 
employment_tenure_groups,
person_home_ownership,
count(*) as total_loans,
sum(default_flag) as default_loans,
cast(100.00*sum(default_flag)/count(*)as decimal(5,2)) as default_rate,
sum(loan_amt) as total_loan_amt,
sum(defaulted_loan_amt) as defaulted_loan_amt
from loan_analysis
group by employment_tenure_groups,person_home_ownership



--  	Loan intent × Loan grade
select 
loan_intent,
loan_grade,
count(*) as total_loans,
sum(default_flag) as default_loans,
cast(100.00*sum(default_flag)/count(*)as decimal(5,2)) as default_rate,
sum(loan_amt) as total_loan_amt,
sum(defaulted_loan_amt) as defaulted_loan_amt
from loan_analysis
group by loan_intent,loan_grade




--	Interest rate × Loan amount
select 
interest_rate_bands,
loan_amount_brackets,
count(*) as total_loans,
sum(default_flag) as default_loans,
cast(100.00*sum(default_flag)/count(*)as decimal(5,2)) as default_rate,
sum(loan_amt) as total_loan_amt,
sum(defaulted_loan_amt) as defaulted_loan_amt
from loan_analysis
group by interest_rate_bands,loan_amount_brackets
