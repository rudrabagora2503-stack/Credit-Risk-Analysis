# Credit risk | Python findings

Across 32,581 loan records, the median loan amount was 20% higher in the defaulted group, while median annual income was 30.8% lower. The median loan-to-income ratio was 24% versus 13%, an 11 percentage point gap. This ratio compares original loan principal with annual income. It does not measure monthly repayment burden.

## Comparing outcomes

| Measure | Non-defaulted (25,473) | Defaulted (7,108) |
|---|---:|---:|
| Mean annual income | 70,804.36 | 49,125.65 |
| Median annual income | 60,000 | 41,498 |
| Mean loan amount | 9,237.46 | 10,850.50 |
| Median loan amount | 8,000 | 9,600 |
| Mean interest rate | 10.44% | 13.04% |
| Median interest rate | 10.65% | 13.46% |
| Mean employment length (years) | 4.96 | 4.12 |
| Median employment length (years) | 4 | 3 |
| Mean loan-to-income ratio | 14.89% | 24.88% |
| Median loan-to-income ratio | 13% | 24% |
| Mean age (years) | 27.79 | 27.47 |

The mean interest rate differed by 2.60 percentage points. Pricing may reflect existing credit risk, and 3,116 missing rates were filled using grade averages. Compare results using observed rates alone before interpreting this difference.

## Correlations with default

| Variable | Pearson | Spearman |
|---|---:|---:|
| Loan-to-income ratio | 0.385 | 0.322 |
| Interest rate | 0.334 | 0.318 |
| Annual income | −0.144 | −0.272 |
| Loan amount | 0.105 | 0.084 |
| Employment length | −0.086 | −0.098 |
| Age | −0.021 | −0.033 |
| Credit history length | −0.016 | −0.024 |

Loan-to-income ratio had the largest absolute correlation with default under both methods. Its Spearman correlation was close to that of interest rate. Income showed a stronger relationship by rank. Extreme incomes may influence the linear correlation. Age and credit history were closely correlated with each other (Pearson 0.878), yet each showed little overall correlation with default.

[Pearson heatmap](correlation_heatmap_pearson.png) · [Spearman heatmap](correlation_heatmap_spearman.png)

## Distribution and outliers

Mean annual income was 66,074.85, compared with a median of 55,000 and a maximum of 6,000,000. The median is useful for describing a typical record. The 1.5 × IQR rule flagged the following values for review. All were retained.

| Variable | Upper fence | Flagged | Share of valid rows |
|---|---:|---:|---:|
| Income | 140,250 | 1,484 | 4.55% |
| Loan amount | 23,000 | 1,689 | 5.18% |
| Interest rate | 21.83% | 6 | 0.02% |
| Employment length | 14.5 years | 851 | 2.69% |
| Loan-to-income ratio | 44% | 665 | 2.04% |

Correlations use available pairs. Employment length was missing for 897 loans and age for five. The reported results use ratios rounded to two decimal places before analysis. Use unrounded principal divided by income for precise dashboard thresholds. These descriptive comparisons do not establish causality or predict future outcomes.

## Reproduce the analysis

Install Microsoft ODBC Driver 17 for SQL Server and ensure dbo.loan_analysis is available. The script uses Windows Authentication with localhost\SQLEXPRESS01 and CreditRiskAnalysis by default. Set SQL_SERVER and SQL_DATABASE to override them. Run from the repository root.

```shell
python -m pip install -r requirements.txt
python python/statistical_analysis.py
```

