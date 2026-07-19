/*=========================================================
Project      : Loan Portfolio Analysis
File         : 09_advanced_analysis.sql

Business Question:
Can advanced SQL techniques provide deeper insights into
loan performance and customer behavior?

Objective:
Use CTEs, window functions, ranking, and analytical SQL
to answer complex business questions.

=========================================================*/
-------------------------------------------------------
-- Top 10 States by Total Loan Amount
-------------------------------------------------------

WITH StateLoanAmount AS
(
    SELECT
        addr_state,
        SUM(loan_amnt) AS TotalLoanAmount
    FROM clean_loans
    GROUP BY addr_state
)

SELECT TOP 10
    addr_state,
    TotalLoanAmount,
    RANK() OVER (ORDER BY TotalLoanAmount DESC) AS StateRank
FROM StateLoanAmount;

-------------------------------------------------------
-- Largest Loan in Each Grade
-------------------------------------------------------

SELECT
    grade,
    loan_key,
    loan_amnt,

    ROW_NUMBER() OVER
    (
        PARTITION BY grade
        ORDER BY loan_amnt DESC
    ) AS LoanRank
FROM clean_loans;

-------------------------------------------------------
-- Compare Grade Average to Portfolio Average
-------------------------------------------------------

SELECT
    grade,

    ROUND(AVG(loan_amnt),2) AS GradeAverage,

    ROUND(
        (SELECT AVG(loan_amnt)
         FROM clean_loans),
    2) AS PortfolioAverage
FROM clean_loans
GROUP BY grade;

-------------------------------------------------------
-- Running Total of Loan Amount
-------------------------------------------------------

WITH YearlyLoans AS
(
    SELECT
        YEAR(issue_d) AS LoanYear,
        SUM(loan_amnt) AS TotalLoanAmount
    FROM clean_loans
    GROUP BY YEAR(issue_d)
)

SELECT
    LoanYear,
    TotalLoanAmount,

    SUM(TotalLoanAmount)
    OVER
    (
        ORDER BY LoanYear
    ) AS RunningTotal
FROM YearlyLoans;

-------------------------------------------------------
-- Grade Ranking by Default Rate
-------------------------------------------------------

WITH GradeRisk AS
(
    SELECT
        grade,

        ROUND(
            100.0 *
            SUM(CASE WHEN loan_status='Charged Off' THEN 1 ELSE 0 END)
            / COUNT(*),
        2) AS DefaultRate
    FROM clean_loans
    GROUP BY grade
)

SELECT
    grade,
    DefaultRate,

    DENSE_RANK() OVER
    (
        ORDER BY DefaultRate DESC
    ) AS RiskRank
FROM GradeRisk;

-------------------------------------------------------
-- Contribution by Loan Purpose
-------------------------------------------------------

WITH PurposeSummary AS
(
    SELECT
        purpose,
        SUM(loan_amnt) AS LoanAmount
    FROM clean_loans
    GROUP BY purpose
)

SELECT
    purpose,
    LoanAmount,

    ROUND(
        LoanAmount * 100.0 /
        SUM(LoanAmount) OVER (),
    2) AS PercentageContribution
FROM PurposeSummary
ORDER BY PercentageContribution DESC;

-------------------------------------------------------
-- Top 5 Loans in Each State
-------------------------------------------------------

WITH RankedLoans AS
(
    SELECT
        addr_state,
        loan_key,
        loan_amnt,

        ROW_NUMBER() OVER
        (
            PARTITION BY addr_state
            ORDER BY loan_amnt DESC
        ) AS RankWithinState
    FROM clean_loans
)

SELECT
    addr_state,
    loan_key,
    loan_amnt
FROM RankedLoans
WHERE RankWithinState <= 5
ORDER BY addr_state, loan_amnt DESC;

-------------------------------------------------------
-- Portfolio Summary
-------------------------------------------------------

WITH Portfolio AS
(
    SELECT
        COUNT(*) AS TotalLoans,
        SUM(loan_amnt) AS TotalLoanAmount,
        AVG(int_rate) AS AverageInterestRate
    FROM clean_loans
)

SELECT *
FROM Portfolio;