/*=========================================================
Project      : Loan Portfolio Analysis
File         : 06_risk_analysis.sql

Business Question:
Which borrowers contribute the highest lending risk?

Objective:
Identify risky customer segments by analyzing default rates
across loan grade, purpose, state, verification status,
home ownership, and income levels.

=========================================================*/

-------------------------------------------------------
-- Default Rate by Loan Grade
-------------------------------------------------------

SELECT
    grade,
    COUNT(*) AS TotalLoans,

    SUM(CASE
            WHEN loan_status = 'Charged Off'
            THEN 1
            ELSE 0
        END) AS ChargedOffLoans,

    ROUND(
        100.0 *
        SUM(CASE WHEN loan_status='Charged Off' THEN 1 ELSE 0 END)
        / COUNT(*),
        2
    ) AS DefaultRate
FROM clean_loans
GROUP BY grade
ORDER BY DefaultRate DESC;

-------------------------------------------------------
-- Default Rate by Loan Purpose
-------------------------------------------------------

SELECT
    purpose,
    COUNT(*) AS TotalLoans,

    SUM(CASE
            WHEN loan_status='Charged Off'
            THEN 1
            ELSE 0
        END) AS ChargedOffLoans,

    ROUND(
        100.0 *
        SUM(CASE WHEN loan_status='Charged Off' THEN 1 ELSE 0 END)
        / COUNT(*),
        2
    ) AS DefaultRate
FROM clean_loans
GROUP BY purpose
ORDER BY DefaultRate DESC;

-------------------------------------------------------
-- Default Rate by State
-------------------------------------------------------

SELECT
    addr_state,

    COUNT(*) AS TotalLoans,

    SUM(CASE
            WHEN loan_status='Charged Off'
            THEN 1
            ELSE 0
        END) AS ChargedOffLoans,

    ROUND(
        100.0 *
        SUM(CASE WHEN loan_status='Charged Off' THEN 1 ELSE 0 END)
        / COUNT(*),
        2
    ) AS DefaultRate
FROM clean_loans
GROUP BY addr_state
HAVING COUNT(*) >= 1000
ORDER BY DefaultRate DESC;

-------------------------------------------------------
-- Home Ownership vs Default Rate
-------------------------------------------------------

SELECT
    home_ownership,

    COUNT(*) AS TotalLoans,

    ROUND(
        100.0 *
        SUM(CASE WHEN loan_status='Charged Off' THEN 1 ELSE 0 END)
        / COUNT(*),
        2
    ) AS DefaultRate
FROM clean_loans
GROUP BY home_ownership
ORDER BY DefaultRate DESC;

-------------------------------------------------------
-- Verification Status vs Default Rate
-------------------------------------------------------

SELECT
    verification_status,

    COUNT(*) AS TotalLoans,

    ROUND(
        100.0 *
        SUM(CASE WHEN loan_status='Charged Off' THEN 1 ELSE 0 END)
        / COUNT(*),
        2
    ) AS DefaultRate
FROM clean_loans
GROUP BY verification_status
ORDER BY DefaultRate DESC;

-------------------------------------------------------
-- Default Rate by Income Group
-------------------------------------------------------

SELECT
    CASE
        WHEN annual_inc < 50000 THEN 'Below 50K'
        WHEN annual_inc < 100000 THEN '50K - 100K'
        WHEN annual_inc < 150000 THEN '100K - 150K'
        ELSE '150K+'
    END AS IncomeGroup,

    COUNT(*) AS TotalLoans,

    ROUND(
        100.0 *
        SUM(CASE WHEN loan_status='Charged Off' THEN 1 ELSE 0 END)
        / COUNT(*),
        2
    ) AS DefaultRate
FROM clean_loans
GROUP BY
    CASE
        WHEN annual_inc < 50000 THEN 'Below 50K'
        WHEN annual_inc < 100000 THEN '50K - 100K'
        WHEN annual_inc < 150000 THEN '100K - 150K'
        ELSE '150K+'
    END
ORDER BY DefaultRate DESC;

-------------------------------------------------------
-- Average Interest Rate by Loan Status
-------------------------------------------------------

SELECT
    loan_status,
    ROUND(AVG(int_rate),2) AS AverageInterestRate
FROM clean_loans
GROUP BY loan_status
ORDER BY AverageInterestRate DESC;

-------------------------------------------------------
-- Loan Grade Summary
-------------------------------------------------------

SELECT
    grade,

    COUNT(*) AS TotalLoans,

    ROUND(AVG(int_rate),2) AS AvgInterestRate,

    ROUND(AVG(annual_inc),2) AS AvgIncome,

    ROUND(AVG(dti),2) AS AvgDTI,

    ROUND(
        100.0 *
        SUM(CASE WHEN loan_status='Charged Off' THEN 1 ELSE 0 END)
        / COUNT(*),
        2
    ) AS DefaultRate
FROM clean_loans
GROUP BY grade
ORDER BY DefaultRate DESC;