# Credit risk analysis | Exploratory findings

The portfolio contains 32,581 loans. Of these, 7,108 defaulted (21.82%) and 25,473 did not. Original principal totaled 312,431,300, averaging 9,589.37 per loan. Loans that defaulted accounted for 77,125,375 of original principal. Actual losses cannot be determined without repayment and recovery data.

## Where defaults concentrate

Loans in the two reported bands starting at 30% made up 13.30% of loans but accounted for 40.11% of defaults and 55.21% of original principal on defaulted loans.

| Loan amount / annual income | Loans | Defaults | Default rate |
|---|---:|---:|---:|
| Below 10% | 8,926 | 1,008 | 11.29% |
| 10% to under 20% | 12,507 | 1,825 | 14.59% |
| 20% to under 30% | 6,815 | 1,424 | 20.90% |
| 30% to under 40% | 2,979 | 1,849 | 62.07% |
| 40% and above | 1,354 | 1,002 | 74.00% |

The sharpest increase occurs between the two bands on either side of 30%. In the lower-middle income group, the rate rose from 20.35% for loans at 20–<30% of income to 72.01% at 40% or above. The table uses the reported SQL bands.

## Borrower characteristics

- **Income.** The low-income group had the highest rate (1,221 of 2,243, or 54.44%). The lower-middle group recorded the most defaults (3,218), while the middle-income group had the largest principal on defaulted loans (32,629,350).
- **Housing and employment.** Among loans with 1–4 years of employment, default rates were 31.68% for renters, 12.33% for mortgage holders and 7.64% for owners. Income and loan size may differ across these groups.
- **Age and missing data.** The 55+ group recorded 39 defaults in 154 loans. The five loans with unknown ages provide too little evidence for a comparison. Unknown employment tenure had 283 defaults in 897 loans and should remain a separate category.

## Why compare previous defaults within grades?

| Loan grade | Previous default on file | No previous default on file |
|---|---:|---:|
| All grades | 37.81% | 18.39% |
| C | 19.69% | 21.80% |
| D | 60.07% | 57.94% |

The overall gap of 19.41 percentage points shrinks in grade D and reverses in grade C. Differences in grade composition may explain part of the overall gap. Compare grades with both history groups before drawing conclusions about the additional information provided by previous defaults.

## Loan characteristics

- **Grade.** Grade G had the highest rate (63 of 64 loans), while grade D accounted for the most defaults (2,141) and the largest defaulted principal (22,800,100).
- **Purpose.** Debt consolidation had the highest rate (28.59%). Medical loans had the most defaults (1,621) and the largest defaulted principal (18,146,000). Within grade B, debt consolidation had a higher rate than education (18.70% versus 15.65%).
- **Size and interest.** Very large loans had a 33.68% default rate versus 17.96% for medium loans. Among small loans, rates ranged from 9.02% below 8% interest to 70.43% in the 16.01%–20% band. Pricing may reflect existing risk. Repeat this comparison excluding imputed rates.

## Scope and validation

These figures describe recorded loan outcomes. Each row counts as one loan. Default rate equals the number of loans with loan_status = 1 divided by all loans in that group. The five ratio bands reconcile to the portfolio counts and principal totals. These associations do not establish causation or justify a lending cutoff.

## Why the dashboard threshold differs from the SQL bands

The SQL analysis rounds the ratio to two decimal places before grouping. A loan at 29.5% therefore enters the 30% to under 40% band. The Power BI scenario compares the unrounded ratio with the selected limit and retains loans exactly at the limit.

At a 30% limit, 28,555 loans remain (87.64%). The observed default rate falls from 21.82% to 15.17%. The excluded loans include 41,815,125 in original principal associated with defaults. This historical comparison cannot establish how much money a lender would save.

See [Python findings](python_findings.md) for comparisons by loan outcome, correlations and outlier checks.
