import pandas as pd
import numpy as np
import pyodbc
import matplotlib.pyplot as plt
import seaborn as sns

conn = pyodbc.connect(
    "DRIVER={ODBC Driver 17 for SQL Server};"
    "SERVER=localhost\\SQLEXPRESS01;"
    "DATABASE=CreditRiskAnalysis;"
    "Trusted_Connection=yes;"
    "TrustServerCertificate=yes;"
)

# Query your view just like a table
df = pd.read_sql("SELECT * FROM dbo.loan_analysis", conn)

conn.close()
# print(df.info())


numerical_cols = [
    'person_age',
    'person_income',
    'person_emp_length',
    'loan_amt',
    'loan_int_rate',
    'calculated_loan_to_income',
    'cb_person_cred_hist_length',
    'default_flag'
]

df_corr = df[numerical_cols]
pearson_corr = df_corr.corr(method='pearson')
extract_corr = pearson_corr['default_flag'].sort_values(ascending=False)
spearman_corr = df_corr.corr(method='spearman')
#print(pearson_corr,extract_corr,spearman_corr)

#--------------------------Pearson Correlation Heatmap--------------------------

plt.figure(figsize=(12, 8))

sns.heatmap(
    pearson_corr,
    annot=True,
    fmt='.2f',
    cmap='RdBu_r',
    center=0,
    vmin=-1,
    vmax=1,
    linewidths=0.5,
    square=True
)

plt.title(
    'Credit Risk — Pearson Correlation Matrix',
    fontsize=16,
    fontweight='bold',
    pad=20
)

plt.xticks(rotation=45, ha='right')
plt.yticks(rotation=0)

plt.tight_layout()

plt.savefig('correlation_heatmap_pearson.png',
            dpi=300, bbox_inches='tight')

#plt.show()

#--------------------------Spearman Correlation Heatmap--------------------------

plt.figure(figsize=(12, 8))

sns.heatmap(
    spearman_corr,
    annot=True,
    fmt='.2f',
    cmap='RdBu_r',
    center=0,
    vmin=-1,
    vmax=1,
    linewidths=0.5,
    square=True
)

plt.title(
    'Credit Risk — Spearman Correlation Matrix',
    fontsize=16,
    fontweight='bold',
    pad=20
)

plt.xticks(rotation=45, ha='right')
plt.yticks(rotation=0)

plt.tight_layout()

plt.savefig('correlation_heatmap_spearman.png',
            dpi=300, bbox_inches='tight')

#plt.show()



#------------------------------Distribution analysis------------------------------

parameters = ['person_income', 'loan_amt', 'loan_int_rate', 'person_emp_length', 'calculated_loan_to_income']

distributiion_analysis=df[parameters].describe()

#-------------------------------outlier analysis---------------------------------
for i in parameters:
    q1=df[i].quantile(0.25)
    q3=df[i].quantile(0.75)
    iqr=q3-q1
    lower_bound=q1-1.5*iqr
    upper_bound=q3+1.5*iqr
    outlier_count=df[(df[i]<lower_bound) | (df[i]>upper_bound)].shape[0]
    #print(f"Analysis of {i}: Q1={q1}, Q3={q3}, IQR={iqr}, Lower Bound={lower_bound}, Upper Bound={upper_bound}, Outlier Count={outlier_count}, \n")


#-------------------------------comparative analysis---------------------------------
# Comparative analysis

comparative_analysis = df.groupby('default_flag').agg(
    avg_annual_income=('person_income', 'mean'),
    median_annual_income=('person_income', 'median'),

    avg_loan_amount=('loan_amt', 'mean'),
    median_loan_amount=('loan_amt', 'median'),

    avg_interest_rate=('loan_int_rate', 'mean'),
    median_interest_rate=('loan_int_rate', 'median'),

    avg_emp_length=('person_emp_length', 'mean'),
    median_emp_length=('person_emp_length', 'median'),

    avg_loan_to_income=('calculated_loan_to_income', 'mean'),
    median_loan_to_income=('calculated_loan_to_income', 'median'),

    avg_person_age=('person_age', 'mean'))

comparative_analysis = comparative_analysis.rename(
    index={0: 'Non-Defaulted', 1: 'Defaulted'})

print(comparative_analysis.round(4).T)
