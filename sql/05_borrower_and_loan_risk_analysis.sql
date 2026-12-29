create or alter view loan_analysis as
(select
*,
case when loan_status='1' then 1 
	else 0 end as default_flag,
case when loan_status='1' then loan_amt
	else 0 end as defaulted_loan_amt
from featured_loans)

--default rates across different age groups
select
age_group,
count(*) as total_loans,
sum(default_flag) as default_loans,
cast(100.00*sum(default_flag)/count(*) as decimal(10,3)) as default_rate,
sum(loan_amt) as total_loan_amt,
sum(defaulted_loan_amt) as defaulted_loan_amt
from loan_analysis
group by age_group


--default rates across different annual income brackets
select
annual_income_brackets,
count(*) as total_loans,
sum(default_flag) as default_loans,
cast(100.00*sum(default_flag)/count(*) as decimal(10,3)) as default_rate,
sum(loan_amt) as total_loan_amt,
sum(defaulted_loan_amt) as defaulted_loan_amt
from loan_analysis
group by annual_income_brackets

--default rates across different employement tenure
select
employment_tenure_groups,
count(*) as total_loans,
sum(default_flag) as default_loans,
cast(100.00*sum(default_flag)/count(*) as decimal(10,3)) as default_rate,
sum(loan_amt) as total_loan_amt,
sum(defaulted_loan_amt) as defaulted_loan_amt
from loan_analysis
group by employment_tenure_groups


--default rates across different home ownerships
select
person_home_ownership,
count(*) as total_loans,
sum(default_flag) as default_loans,
cast(100.00*sum(default_flag)/count(*) as decimal(10,3)) as default_rate,
sum(loan_amt) as total_loan_amt,
sum(defaulted_loan_amt) as defaulted_loan_amt
from loan_analysis
group by person_home_ownership


--default rates across previous default history
select
cb_person_default_on_file,
count(*) as total_loans,
sum(default_flag) as default_loans,
cast(100.00*sum(default_flag)/count(*) as decimal(10,3)) as default_rate,
sum(loan_amt) as total_loan_amt,
sum(defaulted_loan_amt) as defaulted_loan_amt

from loan_analysis
group by cb_person_default_on_file



--default rates across credit history lenght
select
cb_person_cred_hist_length,
count(*) as total_loans,
sum(default_flag) as default_loans,
cast(100.00*sum(default_flag)/count(*) as decimal(10,3)) as default_rate,
sum(loan_amt) as total_loan_amt,
sum(defaulted_loan_amt) as defaulted_loan_amt

from loan_analysis
group by cb_person_cred_hist_length


--default rates across different loan intents
select
loan_intent,
count(*) as total_loans,
sum(default_flag) as default_loans,
cast(100.00*sum(default_flag)/count(*) as decimal(10,3)) as default_rate,
sum(loan_amt) as total_loan_amt,
sum(defaulted_loan_amt) as defaulted_loan_amt

from loan_analysis
group by loan_intent


--default rates across different interest rate bands
select
interest_rate_bands,
count(*) as total_loans,
sum(default_flag) as default_loans,
cast(100.00*sum(default_flag)/count(*) as decimal(10,3)) as default_rate,
sum(loan_amt) as total_loan_amt,
sum(defaulted_loan_amt) as defaulted_loan_amt

from loan_analysis
group by interest_rate_bands


--default rates across different loan grades
select
loan_grade,
count(*) as total_loans,
sum(default_flag) as default_loans,
cast(100.00*sum(default_flag)/count(*) as decimal(10,3)) as default_rate,
sum(loan_amt) as total_loan_amt,
sum(defaulted_loan_amt) as defaulted_loan_amt

from loan_analysis
group by loan_grade


--default rates across different loan amount brackets
select
loan_amount_brackets,
count(*) as total_loans,
sum(default_flag) as default_loans,
cast(100.00*sum(default_flag)/count(*) as decimal(10,3)) as default_rate,
sum(loan_amt) as total_loan_amt,
sum(defaulted_loan_amt) as defaulted_loan_amt
from loan_analysis
group by loan_amount_brackets


--default rates across different loan to income ratio bands
select
loan_income_ratio_bands,
count(*) as total_loans,
sum(default_flag) as default_loans,
cast(100.00*sum(default_flag)/count(*) as decimal(10,3)) as default_rate,
sum(loan_amt) as total_loan_amt,
sum(defaulted_loan_amt) as defaulted_loan_amt

from loan_analysis
group by loan_income_ratio_bands
