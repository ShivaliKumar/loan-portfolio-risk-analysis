/*=========================================================
Project      : Loan Portfolio Analysis
File         : 07_customer_analysis.sql

Business Question:
Who are our borrowers?

Objective:
Analyze customer demographics, borrowing behavior, and
repayment characteristics to understand the loan portfolio.

=========================================================*/
-------------------------------------------------------
-- Borrowers by Home Ownership
-------------------------------------------------------

SELECT
    home_ownership,
    COUNT(*) AS TotalBorrowers
FROM clean_loans
GROUP BY home_ownership
ORDER BY TotalBorrowers DESC;

-------------------------------------------------------
-- Borrowers by Employment Length
-------------------------------------------------------

SELECT
    emp_length,
    COUNT(*) AS TotalBorrowers
FROM clean_loans
GROUP BY emp_length
ORDER BY TotalBorrowers DESC;

-------------------------------------------------------
-- Average Loan Amount by Grade
-------------------------------------------------------

SELECT
    grade,
    ROUND(AVG(loan_amnt),2) AS AverageLoanAmount
FROM clean_loans
GROUP BY grade
ORDER BY grade;

-------------------------------------------------------
-- Average Income by Loan Grade
-------------------------------------------------------

SELECT
    grade,
    ROUND(AVG(annual_inc),2) AS AverageIncome
FROM clean_loans
GROUP BY grade
ORDER BY grade;

-------------------------------------------------------
-- Average Loan Amount by Loan Purpose
-------------------------------------------------------

SELECT
    purpose,
    ROUND(AVG(loan_amnt),2) AS AverageLoanAmount
FROM clean_loans
GROUP BY purpose
ORDER BY AverageLoanAmount DESC;

-------------------------------------------------------
-- Top 10 States by Loan Volume
-------------------------------------------------------

SELECT TOP 10
    addr_state,
    COUNT(*) AS TotalLoans
FROM clean_loans
GROUP BY addr_state
ORDER BY TotalLoans DESC;

-------------------------------------------------------
-- Average Interest Rate by Loan Grade
-------------------------------------------------------

SELECT
    grade,
    ROUND(AVG(int_rate),2) AS AverageInterestRate
FROM clean_loans
GROUP BY grade
ORDER BY grade;

-------------------------------------------------------
-- Borrowers by Verification Status
-------------------------------------------------------

SELECT
    verification_status,
    COUNT(*) AS TotalBorrowers
FROM clean_loans
GROUP BY verification_status
ORDER BY TotalBorrowers DESC;

-------------------------------------------------------
-- Loan Term Distribution
-------------------------------------------------------

SELECT
    term,
    COUNT(*) AS TotalLoans
FROM clean_loans
GROUP BY term
ORDER BY term;

-------------------------------------------------------
-- Most Common Loan Purposes
-------------------------------------------------------

SELECT
    purpose,
    COUNT(*) AS TotalLoans
FROM clean_loans
GROUP BY purpose
ORDER BY TotalLoans DESC;

-------------------------------------------------------
-- Average Monthly Installment by Grade
-------------------------------------------------------

SELECT
    grade,
    ROUND(AVG(installment),2) AS AverageInstallment
FROM clean_loans
GROUP BY grade
ORDER BY grade;

-------------------------------------------------------
-- Customer Profile Summary
-------------------------------------------------------

SELECT
    ROUND(AVG(annual_inc),2) AS AverageIncome,
    ROUND(AVG(dti),2) AS AverageDTI,
    ROUND(AVG(loan_amnt),2) AS AverageLoanAmount,
    ROUND(AVG(int_rate),2) AS AverageInterestRate,
    ROUND(AVG(installment),2) AS AverageInstallment,
    ROUND(AVG(open_acc),2) AS AverageOpenAccounts,
    ROUND(AVG(total_acc),2) AS AverageTotalAccounts
FROM clean_loans;