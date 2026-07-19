/*=========================================================
Project      : Loan Portfolio Analysis
File         : 05_kpi_analysis.sql

Business Question:
How is the overall loan portfolio performing?

Objective:
Calculate key portfolio KPIs to measure lending activity,
borrower quality, repayment performance, and portfolio risk.

=========================================================*/

-------------------------------------------------------
-- KPI 1: Total Number of Loans
-------------------------------------------------------

SELECT
    COUNT(*) AS TotalLoans
FROM clean_loans;

-------------------------------------------------------
-- KPI 2: Total Loan Amount
-------------------------------------------------------

SELECT
    SUM(loan_amnt) AS TotalLoanAmount
FROM clean_loans;

-------------------------------------------------------
-- KPI 3: Total Funded Amount
-------------------------------------------------------

SELECT
    SUM(funded_amnt) AS TotalFundedAmount
FROM clean_loans;

-------------------------------------------------------
-- KPI 4: Total Amount Recovered
-------------------------------------------------------

SELECT
    SUM(total_pymnt) AS TotalRecoveredAmount
FROM clean_loans;

-------------------------------------------------------
-- KPI 5: Average Loan Amount
-------------------------------------------------------

SELECT
    ROUND(AVG(loan_amnt),2) AS AverageLoanAmount
FROM clean_loans;

-------------------------------------------------------
-- KPI 6: Average Interest Rate
-------------------------------------------------------

SELECT
    ROUND(AVG(int_rate),2) AS AverageInterestRate
FROM clean_loans;

-------------------------------------------------------
-- KPI 7: Average Annual Income
-------------------------------------------------------

SELECT
    ROUND(AVG(annual_inc),2) AS AverageAnnualIncome
FROM clean_loans;

-------------------------------------------------------
-- KPI 8: Average Debt-to-Income Ratio
-------------------------------------------------------

SELECT
    ROUND(AVG(dti),2) AS AverageDTI
FROM clean_loans;

-------------------------------------------------------
-- KPI 9: Fully Paid Loans
-------------------------------------------------------

SELECT
    COUNT(*) AS FullyPaidLoans
FROM clean_loans
WHERE loan_status = 'Fully Paid';

-------------------------------------------------------
-- KPI 10: Charged-Off Loans
-------------------------------------------------------

SELECT
    COUNT(*) AS ChargedOffLoans
FROM clean_loans
WHERE loan_status = 'Charged Off';

-------------------------------------------------------
-- KPI 11: Default Rate
-------------------------------------------------------

SELECT
    ROUND(
        100.0 *
        SUM(CASE WHEN loan_status = 'Charged Off' THEN 1 ELSE 0 END)
        / COUNT(*),
    2) AS DefaultRatePercentage
FROM clean_loans;

-------------------------------------------------------
-- KPI 12: Fully Paid Rate
-------------------------------------------------------

SELECT
    ROUND(
        100.0 *
        SUM(CASE WHEN loan_status = 'Fully Paid' THEN 1 ELSE 0 END)
        / COUNT(*),
    2) AS FullyPaidRatePercentage
FROM clean_loans;

-------------------------------------------------------
-- Executive Portfolio Summary
-------------------------------------------------------

SELECT
    COUNT(*) AS TotalLoans,
    SUM(loan_amnt) AS TotalLoanAmount,
    SUM(funded_amnt) AS TotalFundedAmount,
    SUM(total_pymnt) AS TotalRecoveredAmount,
    ROUND(AVG(loan_amnt),2) AS AverageLoanAmount,
    ROUND(AVG(int_rate),2) AS AverageInterestRate,
    ROUND(AVG(annual_inc),2) AS AverageAnnualIncome,
    ROUND(AVG(dti),2) AS AverageDTI,

    SUM(CASE WHEN loan_status = 'Fully Paid' THEN 1 ELSE 0 END) AS FullyPaidLoans,
    SUM(CASE WHEN loan_status = 'Charged Off' THEN 1 ELSE 0 END) AS ChargedOffLoans,

    ROUND(
        100.0 * SUM(CASE WHEN loan_status = 'Charged Off' THEN 1 ELSE 0 END)
        / COUNT(*),
    2) AS DefaultRatePercentage,

    ROUND(
        100.0 * SUM(CASE WHEN loan_status = 'Fully Paid' THEN 1 ELSE 0 END)
        / COUNT(*),
    2) AS FullyPaidRatePercentage
FROM clean_loans;