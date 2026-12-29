# Credit Risk Analysis

How much of the historical portfolio would remain under a 30% loan-to-income limit, and how would its default rate differ?

An interactive Power BI report compares the original portfolio with loans that meet a user-selected limit. SQL Server prepares the loan records and Python checks the patterns across borrower and loan characteristics.

## Portfolio at a glance

| Metric | All loans | Loan-to-income ≤ 30% |
|---|---:|---:|
| Loans | 32,581 | 28,555 |
| Original principal | 312,431,300 | 248,797,050 |
| Observed default rate | 21.82% | 15.17% |
| Original principal on defaulted loans | 77,125,375 | 35,310,250 |

The scenario retains **87.64% of loans**. The observed default rate is **6.64 percentage points lower**, calculated before rounding. The excluded loans include 41.82 million in principal associated with defaults. Actual losses cannot be calculated without repayments and recoveries.

## Explore the dashboard

**Portfolio Overview** compares default rates by grade and interest rate, then shows where principal is concentrated by loan purpose.

![Portfolio overview](powerbi/screenshots/portfolio_overview.jpg)

**Borrower Risk & Scenarios** compares income, home ownership and loan burden. Move the loan-to-income slider to see the historical trade-off between portfolio size and default rate. Clear the other filters and set the slider to 100 to reproduce the full portfolio.

![Borrower risk and scenarios](powerbi/screenshots/borrower_risk_scenarios.jpg)

## Findings and recommendations

- **Investigate the change around 30%.** The reported default rate rises from 20.90% in the 20–<30% band to 62.07% in the 30–<40% band. Compare narrower bands using unrounded ratios and test the pattern on another period before drawing a policy conclusion.
- **Track both default frequency and principal.** Grade G had 63 defaults among 64 loans. Grade D had 2,141 defaults and 22.80 million in original principal tied to defaults. Show sample sizes alongside rates and investigate grade D's larger contribution.
- **Compare similar loans.** The 19.41 percentage point overall gap by prior default history reverses within grade C. Compare borrowers within grades before attributing the overall difference to credit history alone.

[SQL findings](docs/eda_findings.md) · [Python findings](docs/python_findings.md)

## Reproduce the analysis

1. Download the [Credit Risk Dataset](https://www.kaggle.com/datasets/laotse/credit-risk-dataset). Save the 32,581-row, 12-column file as `data/raw/credit_risk_dataset.csv` and update the bulk import path in the SQL scripts. Ensure SQL Server can read the file.
2. Use a fresh CreditRiskAnalysis database to avoid replacing existing raw data in SQL Server. Run the [SQL scripts](sql/) in numeric order to load raw_loans and build cleaned_loans, featured_loans and loan_analysis. Check for 32,581 records and 7,108 defaults.
3. Follow the [Python setup](docs/python_findings.md#reproduce-the-analysis) to regenerate the comparison tables and heatmaps.
4. Open the [Power BI report](powerbi/credit%20risk%20analysis.pbix) in Power BI Desktop. Update the SQL Server connection to your instance before refreshing.

## Data quality and scope

Each row represents a loan. The source has no unique borrower identifier, so identical records were retained. Missing employment tenure remains unknown. Missing interest rates were filled with loan-grade averages. The scenario uses unrounded loan principal divided by annual income and includes loans exactly at the limit. The SQL band analysis used rounded ratios.

This exploratory analysis describes recorded outcomes. It cannot establish causal effects, future performance or an optimal approval threshold.

## Author

[Rudra Bagora](https://github.com/rudrabagora2503-stack)
BS in Data Science and AI, IIT Jodhpur
