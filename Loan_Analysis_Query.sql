use loan_analysis;
show tables;
describe finance_1;
describe finance_2;


SELECT COUNT(*) AS joined_rows
FROM finance_1 f1
JOIN finance_2 f2 ON f2.id = f1.id;      -- should be 39717

-- KPI 1 Year wise loan amount stats (with YoY %)

WITH yearly AS (
    SELECT issue_year,
           COUNT(*)                     AS total_loans,
           SUM(loan_amount)             AS total_loan_amount,
           ROUND(AVG(loan_amount), 2)   AS avg_loan_amount,
           MAX(loan_amount)             AS max_loan_amount,
           MIN(loan_amount)             AS min_loan_amount
    FROM finance_1
    GROUP BY issue_year
)
SELECT issue_year, total_loans, total_loan_amount, avg_loan_amount,
       max_loan_amount, min_loan_amount,
       ROUND(100 * (total_loan_amount - LAG(total_loan_amount) OVER (ORDER BY issue_year))
                 / LAG(total_loan_amount) OVER (ORDER BY issue_year), 2) AS yoy_pct
FROM yearly
ORDER BY issue_year;

-- KPI 2: Grade and sub grade wise revol_bal

SELECT f1.grade,
       f1.sub_grade,
       COUNT(*)                    AS total_loans,
       SUM(f2.revol_bal)           AS total_revol_bal,
       ROUND(AVG(f2.revol_bal), 2) AS avg_revol_bal
FROM finance_1 f1
JOIN finance_2 f2 ON f2.id = f1.id
GROUP BY f1.grade, f1.sub_grade
ORDER BY f1.grade, f1.sub_grade;


-- KPI 3: Total payment, Verified vs Not Verified

SELECT f1.verification_status,
       COUNT(*)                    AS total_loans,
       SUM(f2.total_payment)       AS total_payment,
       ROUND(100 * SUM(f2.total_payment) / SUM(SUM(f2.total_payment)) OVER (), 2) AS pct_of_total,
       ROUND(AVG(f2.total_payment), 2) AS avg_payment_per_loan
FROM finance_1 f1
JOIN finance_2 f2 ON f2.id = f1.id
GROUP BY f1.verification_status;

-- KPI 4: State wise and last credit pull wise loan status
-- 4a. By state

SELECT f1.addr_state,
       SUM(f1.loan_status = 'Fully Paid')  AS fully_paid,
       SUM(f1.loan_status = 'Current')     AS current_loans,
       SUM(f1.loan_status = 'Charged Off') AS charged_off,
       COUNT(*)                            AS total_loans,
       ROUND(100 * SUM(f1.loan_status = 'Charged Off') / COUNT(*), 2) AS charged_off_pct
FROM finance_1 f1
JOIN finance_2 f2 ON f2.id = f1.id
GROUP BY f1.addr_state
ORDER BY total_loans DESC;

-- 4b. By last credit pull year

SELECT COALESCE(CAST(f2.pull_year AS CHAR), 'Unknown') AS pull_year,
       SUM(f1.loan_status = 'Fully Paid')  AS fully_paid,
       SUM(f1.loan_status = 'Current')     AS current_loans,
       SUM(f1.loan_status = 'Charged Off') AS charged_off,
       COUNT(*)                            AS total_loans
FROM finance_1 f1
JOIN finance_2 f2 ON f2.id = f1.id
GROUP BY f2.pull_year
ORDER BY f2.pull_year;

-- KPI 5: Home ownership vs last payment date

SELECT f1.home_ownership,
       COALESCE(CAST(f2.pay_year AS CHAR), 'No Payment') AS last_payment_year,
       COUNT(*)                          AS total_loans,
       SUM(f2.last_payment_amount)       AS total_last_payment,
       ROUND(AVG(f2.last_payment_amount), 2) AS avg_last_payment
FROM finance_1 f1
JOIN finance_2 f2 ON f2.id = f1.id
GROUP BY f1.home_ownership, f2.pay_year
ORDER BY f1.home_ownership, f2.pay_year;
