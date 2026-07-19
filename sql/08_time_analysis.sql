/*=========================================================
Project      : Loan Portfolio Analysis
File         : 08_time_analysis.sql

Business Question:
How has the lending portfolio changed over time?

Objective:
Analyze monthly and yearly trends in loan issuance,
funding, repayments, and defaults.

=========================================================*/
-------------------------------------------------------
-- Loans Issued Per Year
-------------------------------------------------------

SELECT
    YEAR(issue_d) AS LoanYear,
    COUNT(*) AS TotalLoans
FROM clean_loans
GROUP BY YEAR(issue_d)
ORDER BY LoanYear;

-------------------------------------------------------
-- Total Loan Amount Per Year
-------------------------------------------------------

SELECT
    YEAR(issue_d) AS LoanYear,
    SUM(loan_amnt) AS TotalLoanAmount
FROM clean_loans
GROUP BY YEAR(issue_d)
ORDER BY LoanYear;

-------------------------------------------------------
-- Total Funded Amount Per Year
-------------------------------------------------------

SELECT
    YEAR(issue_d) AS LoanYear,
    SUM(funded_amnt) AS TotalFundedAmount
FROM clean_loans
GROUP BY YEAR(issue_d)
ORDER BY LoanYear;

-------------------------------------------------------
-- Average Interest Rate by Year
-------------------------------------------------------

SELECT
    YEAR(issue_d) AS LoanYear,
    ROUND(AVG(int_rate),2) AS AverageInterestRate
FROM clean_loans
GROUP BY YEAR(issue_d)
ORDER BY LoanYear;

-------------------------------------------------------
-- Monthly Loan Volume
-------------------------------------------------------

SELECT
    YEAR(issue_d) AS LoanYear,
    MONTH(issue_d) AS LoanMonth,
    COUNT(*) AS TotalLoans
FROM clean_loans
GROUP BY
    YEAR(issue_d),
    MONTH(issue_d)
ORDER BY
    LoanYear,
    LoanMonth;

-------------------------------------------------------
-- Monthly Default Rate
-------------------------------------------------------

SELECT
    YEAR(issue_d) AS LoanYear,
    MONTH(issue_d) AS LoanMonth,

    ROUND(
        100.0 *
        SUM(CASE WHEN loan_status='Charged Off' THEN 1 ELSE 0 END)
        / COUNT(*),
        2
    ) AS DefaultRate
FROM clean_loans
GROUP BY
    YEAR(issue_d),
    MONTH(issue_d)
ORDER BY
    LoanYear,
    LoanMonth;

-------------------------------------------------------
-- Monthly Default Rate
-------------------------------------------------------

SELECT
    YEAR(issue_d) AS LoanYear,
    MONTH(issue_d) AS LoanMonth,

    ROUND(
        100.0 *
        SUM(CASE WHEN loan_status='Charged Off' THEN 1 ELSE 0 END)
        / COUNT(*),
        2
    ) AS DefaultRate
FROM clean_loans
GROUP BY
    YEAR(issue_d),
    MONTH(issue_d)
ORDER BY
    LoanYear,
    LoanMonth;