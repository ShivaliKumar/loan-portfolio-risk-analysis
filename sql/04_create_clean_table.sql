/*=========================================================
Project      : Loan Portfolio Analysis
File         : 04_create_clean_table.sql

Description:
Creates an analysis-ready loan table by converting raw
text fields into appropriate SQL data types.

=========================================================*/

CREATE TABLE clean_loans
(
    loan_key INT IDENTITY(1,1) PRIMARY KEY,

    loan_amnt DECIMAL(12,2),
    funded_amnt DECIMAL(12,2),
    funded_amnt_inv DECIMAL(12,2),

    term INT,

    int_rate DECIMAL(5,2),

    installment DECIMAL(12,2),

    grade CHAR(1),
    sub_grade VARCHAR(5),

    emp_title VARCHAR(200),
    emp_length VARCHAR(20),

    home_ownership VARCHAR(30),

    annual_inc DECIMAL(18,2),

    verification_status VARCHAR(50),

    loan_status VARCHAR(55),

    purpose VARCHAR(100),

    dti DECIMAL(6,2),

    addr_state CHAR(2),

    zip_code VARCHAR(10),

    fico_range_low SMALLINT,
    fico_range_high SMALLINT,

    open_acc SMALLINT,

    pub_rec SMALLINT,

    revol_bal DECIMAL(18,2),

    revol_util DECIMAL(5,2),

    total_acc SMALLINT,

    issue_d DATE,

    earliest_cr_line DATE,

    last_pymnt_d DATE,

    last_credit_pull_d DATE,

    total_pymnt DECIMAL(18,2),

    total_rec_prncp DECIMAL(18,2),

    total_rec_int DECIMAL(18,2),

    recoveries DECIMAL(18,2),

    collection_recovery_fee DECIMAL(18,2),

    last_pymnt_amnt DECIMAL(18,2)
);

INSERT INTO clean_loans
(
    loan_amnt,
    funded_amnt,
    funded_amnt_inv,
    term,
    int_rate,
    installment,
    grade,
    sub_grade,
    emp_title,
    emp_length,
    home_ownership,
    annual_inc,
    verification_status,
    loan_status,
    purpose,
    dti,
    addr_state,
    zip_code,
    open_acc,
    pub_rec,
    revol_bal,
    revol_util,
    total_acc,
    issue_d,
    earliest_cr_line,
    last_pymnt_d,
    last_credit_pull_d,
    total_pymnt,
    total_rec_prncp,
    total_rec_int,
    recoveries,
    collection_recovery_fee,
    last_pymnt_amnt
)
SELECT
    TRY_CAST(loan_amnt AS DECIMAL(12,2)),
    TRY_CAST(funded_amnt AS DECIMAL(12,2)),
    TRY_CAST(funded_amnt_inv AS DECIMAL(12,2)),

    TRY_CAST(REPLACE(term,' months','') AS INT),

    TRY_CAST(REPLACE(int_rate,'%','') AS DECIMAL(5,2)),

    TRY_CAST(installment AS DECIMAL(12,2)),

    grade,
    sub_grade,

    NULLIF(LTRIM(RTRIM(emp_title)),''),

    NULLIF(LTRIM(RTRIM(emp_length)),''),

    home_ownership,

    TRY_CAST(annual_inc AS DECIMAL(18,2)),

    verification_status,

    loan_status,

    purpose,

    TRY_CAST(dti AS DECIMAL(6,2)),

    addr_state,

    zip_code,

    TRY_CAST(open_acc AS SMALLINT),

    TRY_CAST(pub_rec AS SMALLINT),

    TRY_CAST(revol_bal AS DECIMAL(18,2)),

    TRY_CAST(REPLACE(revol_util,'%','') AS DECIMAL(5,2)),

    TRY_CAST(total_acc AS SMALLINT),

    TRY_CONVERT(DATE,'01-' + issue_d,106),

    TRY_CONVERT(DATE,'01-' + earliest_cr_line,106),

    TRY_CONVERT(DATE,'01-' + last_pymnt_d,106),

    TRY_CONVERT(DATE,'01-' + last_credit_pull_d,106),

    TRY_CAST(total_pymnt AS DECIMAL(18,2)),

    TRY_CAST(total_rec_prncp AS DECIMAL(18,2)),

    TRY_CAST(total_rec_int AS DECIMAL(18,2)),

    TRY_CAST(recoveries AS DECIMAL(18,2)),

    TRY_CAST(collection_recovery_fee AS DECIMAL(18,2)),

    TRY_CAST(last_pymnt_amnt AS DECIMAL(18,2))

FROM raw_loans;

SELECT COUNT(*) AS TotalRows
FROM clean_loans;

SELECT TOP 10 *
FROM clean_loans;