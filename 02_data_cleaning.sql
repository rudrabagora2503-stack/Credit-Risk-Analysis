create or alter view cleaned_loans as
with int_rates as
(select loan_grade as grade,round(avg(loan_int_rate),2) as int_rate
from raw_loans
group by loan_grade)

select
case 
	when person_age not between 19 and 100 then NULL
	else person_age
end as person_age,
person_income,
person_home_ownership,
case
	when person_emp_length not between 0 and 60 then NULL
	when person_age<person_emp_length then NULL
	else person_emp_length
end as person_emp_length,
loan_intent,
loan_grade,
loan_amt,
case 
	when loan_int_rate is null then (
	select int_rate from int_rates i
	where r.loan_grade=i.grade)
	else loan_int_rate
end as loan_int_rate,
loan_status,
loan_percent_income,
round(CAST(loan_amt AS DECIMAL(10,2))/ NULLIF(person_income, 0),2) AS calculated_loan_to_income,
cb_person_default_on_file,
cb_person_cred_hist_length
from raw_loans r


