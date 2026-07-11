# Bank Loan Default & Credit Risk Analysis

## Business Problem
Lenders need to identify which borrower segments carry elevated default risk 
so underwriting and pricing decisions can be made proactively rather than 
reactively.

## Dataset
Kaggle "Credit Risk Dataset" — 32,574 loan records (post-cleaning) with borrower 
demographics, loan terms, and default outcomes.

## Tools Used
SQL (MySQL), Python (Pandas, Scikit-learn), Power BI, Excel

## Approach
1. Data cleaning & feature engineering (Python)
2. SQL-based segment analysis across grade, DTI, home ownership, income, 
   loan intent, and employment stability
3. Logistic regression risk model (AUC 0.82) + WOE/IV analysis
4. Power BI dashboard: Portfolio Overview + Risk Segmentation
5. Business recommendation memo

## Key Findings
- Loan-to-income + prior default combination: 8.99% → 76.56% default rate (~8.5x)
- Loan grade: 9.96% → 98.44% default rate (~10x), strongest standalone predictor (IV 0.88)
- Home ownership: 7.47% → 31.57% default rate (~4.2x)
- Model AUC: 0.82, tuned for higher recall on defaulters given asymmetric cost of missed defaults

## Dashboard Preview
![Portfolio Overview](powerbi/screenshots/page1_overview.png)
![Risk Segmentation](powerbi/screenshots/page2_risk_segmentation.png)

## Repo Structure
```
bank-loan-credit-risk-analysis/
├── README.md
├── data/
│   ├── raw/credit_risk_dataset.csv
│   └── cleaned/credit_risk_scored.csv
├── sql/
│   ├── schema.sql
│   └── analysis_queries.sql
├── notebooks/
│   ├── 01_data_cleaning.ipynb
│   └── 02_risk_model.ipynb
├── powerbi/
│   ├── credit_risk_dashboard.pbix
│   └── screenshots/
└── docs/
    └── risk_memo.md
```