/*=========================================================
Project      : Loan Portfolio Analysis
File         : 03_data_cleaning.sql

Description:
Cleans and validates the raw loan data before creating an
analysis-ready table. This script does not modify the raw
dataset; it validates data transformations that will be
used to populate the clean_loans table.

=========================================================*/

-- Numeric Data Validation
SELECT TOP 20
    loan_amnt,
    TRY_CAST(loan_amnt AS DECIMAL(12,2)) AS ConvertedLoanAmount
FROM raw_loans;

SELECT TOP 20
    funded_amnt,
    TRY_CAST(funded_amnt AS DECIMAL(12,2)) AS ConvertedFundedAmount
FROM raw_loans;

SELECT TOP 20
    funded_amnt_inv,
    TRY_CAST(funded_amnt_inv AS DECIMAL(12,2)) AS ConvertedFundedAmountInvestment
FROM raw_loans;

SELECT TOP 20
    installment,
    TRY_CAST(installment AS DECIMAL(12,2)) AS ConvertedInstallment
FROM raw_loans;

SELECT TOP 20
    annual_inc,
    TRY_CAST(annual_inc AS DECIMAL(12,2)) AS ConvertedAnnualIncome
FROM raw_loans;

SELECT TOP 20
    dti,
    TRY_CAST(dti AS DECIMAL(12,2)) AS ConvertedDTI
FROM raw_loans;


-- Validate Loan Amount Conversion
SELECT
    loan_amnt
FROM raw_loans
WHERE
    loan_amnt IS NOT NULL
    AND LTRIM(RTRIM(loan_amnt)) <> ''
    AND TRY_CAST(loan_amnt AS DECIMAL(12,2)) IS NULL;

SELECT
    funded_amnt
FROM raw_loans
WHERE
    funded_amnt IS NOT NULL
    AND LTRIM(RTRIM(funded_amnt)) <> ''
    AND TRY_CAST(funded_amnt AS DECIMAL(12,2)) IS NULL;

SELECT
    funded_amnt_inv
FROM raw_loans
WHERE
    funded_amnt_inv IS NOT NULL
    AND LTRIM(RTRIM(funded_amnt_inv)) <> ''
    AND TRY_CAST(funded_amnt_inv AS DECIMAL(12,2)) IS NULL;

SELECT
    installment
FROM raw_loans
WHERE
    installment IS NOT NULL
    AND LTRIM(RTRIM(installment)) <> ''
    AND TRY_CAST(installment AS DECIMAL(12,2)) IS NULL;

SELECT
    annual_inc
FROM raw_loans
WHERE
    annual_inc IS NOT NULL
    AND LTRIM(RTRIM(annual_inc)) <> ''
    AND TRY_CAST(annual_inc AS DECIMAL(12,2)) IS NULL;

SELECT
    dti
FROM raw_loans
WHERE
    dti IS NOT NULL
    AND LTRIM(RTRIM(dti)) <> ''
    AND TRY_CAST(dti AS DECIMAL(12,2)) IS NULL;

-------------------------------------------------------
-- Percentage Field Validation
-------------------------------------------------------
SELECT
    int_rate,
    TRY_CAST(int_rate AS DECIMAL(5,2)) AS ConvertedInterestRate
FROM raw_loans;

SELECT
    int_rate
FROM raw_loans
WHERE
    int_rate IS NOT NULL
    AND LTRIM(RTRIM(int_rate)) <> ''
    AND TRY_CAST(int_rate AS DECIMAL(5,2)) IS NULL;

SELECT
    revol_util,
    TRY_CAST(revol_util AS DECIMAL(5,2)) AS ConvertedRevolUtil
FROM raw_loans;

SELECT
    revol_util
FROM raw_loans
WHERE
    revol_util IS NOT NULL
    AND LTRIM(RTRIM(revol_util)) <> ''
    AND TRY_CAST(revol_util AS DECIMAL(5,2)) IS NULL;

-------------------------------------------------------
-- Loan Term Validation
-------------------------------------------------------

SELECT DISTINCT term
FROM raw_loans
ORDER BY term;

SELECT
    DISTINCT term,
    REPLACE(term, ' months', '') AS CleanTerm,
    TRY_CAST(REPLACE(term, ' months', '') AS INT) AS ConvertedTerm
FROM raw_loans;

SELECT
    term
FROM raw_loans
WHERE
    term IS NOT NULL
    AND LTRIM(RTRIM(term)) <> ''
    AND TRY_CAST(REPLACE(term, ' months', '') AS INT) IS NULL;

SELECT TOP 20
    issue_d,
    earliest_cr_line,
    last_pymnt_d,
    last_credit_pull_d
FROM raw_loans;

-------------------------------------------------------
-- Date Field Validation
-------------------------------------------------------

SELECT TOP 20
    issue_d,
    TRY_CONVERT(DATE, '01-' + issue_d, 106) AS ConvertedIssueDate
FROM raw_loans;

SELECT TOP 20
    earliest_cr_line,
    TRY_CONVERT(DATE, '01-' + earliest_cr_line, 106) AS ConvertedIssueDate
FROM raw_loans;

SELECT TOP 20
    last_pymnt_d,
    TRY_CONVERT(DATE, '01-' + last_pymnt_d, 106) AS ConvertedIssueDate
FROM raw_loans;

SELECT TOP 20
    last_credit_pull_d,
    TRY_CONVERT(DATE, '01-' + last_credit_pull_d, 106) AS ConvertedIssueDate
FROM raw_loans;

SELECT
    issue_d
FROM raw_loans
WHERE
    issue_d IS NOT NULL
    AND LTRIM(RTRIM(issue_d)) <> ''
    AND TRY_CONVERT(DATE, '01-' + issue_d, 106) IS NULL;

SELECT
    earliest_cr_line
FROM raw_loans
WHERE
    earliest_cr_line IS NOT NULL
    AND LTRIM(RTRIM(earliest_cr_line)) <> ''
    AND TRY_CONVERT(DATE, '01-' + earliest_cr_line, 106) IS NULL;

SELECT
    last_pymnt_d
FROM raw_loans
WHERE
    last_pymnt_d IS NOT NULL
    AND LTRIM(RTRIM(last_pymnt_d)) <> ''
    AND TRY_CONVERT(DATE, '01-' + last_pymnt_d, 106) IS NULL;

SELECT
    last_credit_pull_d
FROM raw_loans
WHERE
    last_credit_pull_d IS NOT NULL
    AND LTRIM(RTRIM(last_credit_pull_d)) <> ''
    AND TRY_CONVERT(DATE, '01-' + last_credit_pull_d, 106) IS NULL;