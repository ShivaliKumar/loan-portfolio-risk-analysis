/*=========================================================
Project      : Loan Portfolio Analysis
File         : 02_data_profiling.sql

Description:
Profiles the raw loan dataset to understand data quality,
missing values and distributions before cleaning.

=========================================================*/

-- Dataset Overview

SELECT COUNT(*) AS TotalColumns
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'raw_loans';

-- Number of rows
SELECT COUNT(*) AS TotalRows
FROM raw_loans;

-- Duplicate Record Check
SELECT
id,
COUNT(*) AS DuplicateCount
FROM raw_loans
GROUP BY id
HAVING COUNT(*) > 1;

-- Missing Value Analysis
SELECT
COUNT(*) AS TotalRows,
COUNT(id) AS LoanID,
COUNT(loan_amnt) AS LoanAmount,
COUNT(int_rate) AS InterestRate,
COUNT(term) AS Term,
COUNT(emp_length) AS Employment,
COUNT(annual_inc) AS Income,
COUNT(issue_d) AS IssueDate,
COUNT(loan_status) AS LoanStatus,
COUNT(addr_state) AS State,
COUNT(purpose) AS Purpose
FROM raw_loans;

-- Empty String Validation
SELECT
SUM(CASE WHEN LTRIM(RTRIM(id))='' THEN 1 ELSE 0 END) LoanID,
SUM(CASE WHEN LTRIM(RTRIM(emp_title))='' THEN 1 ELSE 0 END) EmpTitle,
SUM(CASE WHEN LTRIM(RTRIM(emp_length))='' THEN 1 ELSE 0 END) EmpLength,
SUM(CASE WHEN LTRIM(RTRIM(annual_inc))='' THEN 1 ELSE 0 END) Income
FROM raw_loans;

-- Categorical Data Profiling
-- Loan Status Distribution
SELECT
loan_status,
COUNT(*) AS LoanCount
FROM raw_loans
GROUP BY loan_status
ORDER BY LoanCount DESC;

-- Grade Distribution
SELECT
    grade,
    COUNT(*) AS LoanCount
FROM raw_loans
GROUP BY grade
ORDER BY grade;

-- Home Ownership Distribution
SELECT
    home_ownership,
    COUNT(*) AS LoanCount
FROM raw_loans
GROUP BY home_ownership
ORDER BY LoanCount DESC;

-- Verification Status Distribution
SELECT
    verification_status,
    COUNT(*) AS LoanCount
FROM raw_loans
GROUP BY verification_status
ORDER BY LoanCount DESC;

-- Loan Purpose Distribution
SELECT
    purpose,
    COUNT(*) AS LoanCount
FROM raw_loans
GROUP BY purpose
ORDER BY LoanCount DESC;