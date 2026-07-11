USE credit_risk;
SELECT * FROM credit_risk_dataset LIMIT 10;
SELECT COUNT(*) FROM credit_risk_dataset;
SELECT ROUND(100.0 * SUM(loan_status) / COUNT(*), 2) AS overall_default_rate
FROM credit_risk_dataset;
RENAME TABLE credit_risk_dataset TO loans;
SELECT * FROM credit_risk_dataset LIMIT 10;
SELECT * FROM loans LIMIT 10;
SELECT COUNT(*) FROM loans;
SELECT MAX(person_emp_length), MIN(person_age), MAX(person_age) FROM loans;
DELETE FROM loans WHERE person_age > 100;
DELETE FROM loans WHERE person_emp_length > 60;
SET SQL_SAFE_UPDATES = 0;

-- 1. Overall default rate
SELECT ROUND(100.0 * SUM(loan_status) / COUNT(*), 2) AS overall_default_rate
FROM loans;

-- 2. Default rate by loan grade
SELECT loan_grade,
       COUNT(*) AS total_loans,
       SUM(loan_status) AS defaults,
       ROUND(100.0*SUM(loan_status)/COUNT(*),2) AS default_rate_pct
FROM loans
GROUP BY loan_grade
ORDER BY default_rate_pct DESC;

-- 3. Default rate by loan intent (purpose)
SELECT loan_intent, ROUND(100.0*SUM(loan_status)/COUNT(*),2) AS default_rate_pct
FROM loans GROUP BY loan_intent ORDER BY default_rate_pct DESC;

-- 4. Default rate by home ownership
SELECT person_home_ownership, ROUND(100.0*SUM(loan_status)/COUNT(*),2) AS default_rate_pct
FROM loans GROUP BY person_home_ownership ORDER BY default_rate_pct DESC;

-- 5. High-risk segment: high loan-to-income + prior default on file
SELECT 
  CASE WHEN loan_percent_income >= 0.3 THEN '30%+' ELSE '<30%' END AS dti_band,
  cb_person_default_on_file,
  COUNT(*) AS total,
  ROUND(100.0*SUM(loan_status)/COUNT(*),2) AS default_rate_pct
FROM loans
GROUP BY dti_band, cb_person_default_on_file
ORDER BY default_rate_pct DESC;

-- 6. Employment stability vs default
SELECT 
  CASE WHEN person_emp_length >= 3 THEN 'Stable (3yrs+)' ELSE 'Unstable (<3yrs)' END AS employment_status,
  ROUND(100.0*SUM(loan_status)/COUNT(*),2) AS default_rate_pct
FROM loans GROUP BY employment_status;

-- 7. Income quartile vs default rate (window function)
SELECT income_quartile, ROUND(100.0*SUM(loan_status)/COUNT(*),2) AS default_rate_pct
FROM (
    SELECT *, NTILE(4) OVER (ORDER BY person_income) AS income_quartile
    FROM loans
) t
GROUP BY income_quartile ORDER BY income_quartile;

-- 8. Interest rate vs grade sanity check
SELECT loan_grade, ROUND(AVG(loan_int_rate),2) AS avg_interest_rate
FROM loans GROUP BY loan_grade ORDER BY loan_grade;

SELECT COUNT(*) FROM loans WHERE person_emp_length > 60;
SELECT COUNT(*) FROM loans WHERE person_age > 100;
SELECT COUNT(*) FROM loans;
DROP TABLE loans;

SELECT COUNT(*) FROM loans;

SELECT loan_grade,
       COUNT(*) AS total_loans,
       SUM(loan_status) AS defaults,
       ROUND(100.0*SUM(loan_status)/COUNT(*),2) AS default_rate_pct
FROM loans
GROUP BY loan_grade
ORDER BY default_rate_pct DESC;

-- Default rate by loan intent
SELECT loan_intent, ROUND(100.0*SUM(loan_status)/COUNT(*),2) AS default_rate_pct
FROM loans GROUP BY loan_intent ORDER BY default_rate_pct DESC;

-- Default rate by home ownership
SELECT person_home_ownership, ROUND(100.0*SUM(loan_status)/COUNT(*),2) AS default_rate_pct
FROM loans GROUP BY person_home_ownership ORDER BY default_rate_pct DESC;

-- High-risk segment: high loan-to-income + prior default on file
SELECT 
  CASE WHEN loan_percent_income >= 0.3 THEN '30%+' ELSE '<30%' END AS dti_band,
  cb_person_default_on_file,
  COUNT(*) AS total,
  ROUND(100.0*SUM(loan_status)/COUNT(*),2) AS default_rate_pct
FROM loans
GROUP BY 
  CASE WHEN loan_percent_income >= 0.3 THEN '30%+' ELSE '<30%' END,
  cb_person_default_on_file
ORDER BY default_rate_pct DESC;

-- Employment stability vs default
SELECT 
  CASE WHEN person_emp_length >= 3 THEN 'Stable (3yrs+)' ELSE 'Unstable (<3yrs)' END AS employment_status,
  ROUND(100.0*SUM(loan_status)/COUNT(*),2) AS default_rate_pct
FROM loans GROUP BY employment_status;

-- Income quartile vs default rate
SELECT income_quartile, ROUND(100.0*SUM(loan_status)/COUNT(*),2) AS default_rate_pct
FROM (
    SELECT *, NTILE(4) OVER (ORDER BY person_income) AS income_quartile
    FROM loans
) t
GROUP BY income_quartile ORDER BY income_quartile;

-- Interest rate vs grade sanity check
SELECT loan_grade, ROUND(AVG(loan_int_rate),2) AS avg_interest_rate
FROM loans GROUP BY loan_grade ORDER BY loan_grade;

-- Home ownership row counts (sanity check for the "OTHER" category)
SELECT person_home_ownership, COUNT(*) AS total FROM loans GROUP BY person_home_ownership;