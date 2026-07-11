# Credit Risk Segmentation Findings — Portfolio Review

## Overview
Analysis of 32,574 loan records to identify borrower segments with elevated 
default risk, using SQL segmentation, a logistic regression model, and 
Weight of Evidence / Information Value (WOE/IV) analysis.

## Key Findings

1. **Loan-to-income ratio combined with prior default history is the sharpest 
   risk signal** — borrowers with 30%+ loan-to-income AND a prior default 
   default 76.56% of the time, vs. 8.99% for borrowers with <10% loan-to-income 
   and no prior default (~8.5x spread). This segment is a small share of the 
   portfolio but contributes disproportionate default volume.

2. **Loan grade remains the single strongest standalone predictor** (IV = 0.88) 
   — default rate rises from 9.96% (Grade A) to 98.44% (Grade G), a ~10x spread.

3. **Home ownership is a cheap, easily-verifiable risk signal** — renters default 
   at 31.57% vs. 7.47% for homeowners (~4.2x), and unlike grade or DTI, this is 
   near-instantly verifiable at application time.

4. **Income shows a clean, monotonic gradient** — default rate falls from ~40% 
   in the lowest income quartile to ~9% in the highest.

5. **The logistic regression model (AUC 0.82)** confirms loan grade and home 
   ownership as the dominant multivariate drivers; income and prior-default 
   history show weaker standalone model coefficients because loan grade already 
   incorporates much of that signal — a legitimate finding about how the grading 
   system is constructed, not a contradiction of the SQL analysis.

6. **Credit history length showed negligible predictive power** (IV = 0.003), 
   contrary to conventional underwriting assumptions — likely redundant with 
   loan grade and DTI in this population.

## Recommendation
Tighten approval criteria or apply risk-based pricing for the intersection of 
high loan-to-income (30%+) and prior default history — this segment represents 
a small fraction of the portfolio by volume but a disproportionate share of 
total defaults. Home ownership status is recommended as a low-cost early 
screening signal alongside existing grade-based underwriting.