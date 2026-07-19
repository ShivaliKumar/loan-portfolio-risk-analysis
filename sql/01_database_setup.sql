/*=========================================================
Project      : Loan Portfolio Analysis
Database     : LendingClubDB
Author       : SK
File         : 01_database_setup.sql

Description:
Creates the database, raw table and imports the Lending Club
loan dataset into SQL Server.

=========================================================*/

-- Create Database

CREATE DATABASE LendingClubDB;
GO

USE LendingClubDB;
GO

CREATE TABLE raw_loans (
    [id] NVARCHAR(500), [member_id] NVARCHAR(500), [loan_amnt] NVARCHAR(500), [funded_amnt] NVARCHAR(500),
    [funded_amnt_inv] NVARCHAR(500), [term] NVARCHAR(500), [int_rate] NVARCHAR(500), [installment] NVARCHAR(500),
    [grade] NVARCHAR(500), [sub_grade] NVARCHAR(500), [emp_title] NVARCHAR(500), [emp_length] NVARCHAR(500),
    [home_ownership] NVARCHAR(500), [annual_inc] NVARCHAR(500), [verification_status] NVARCHAR(500),
    [issue_d] NVARCHAR(500), [loan_status] NVARCHAR(500), [pymnt_plan] NVARCHAR(500), [url] NVARCHAR(MAX),
    [desc] NVARCHAR(MAX), [purpose] NVARCHAR(500), [title] NVARCHAR(500), [zip_code] NVARCHAR(500),
    [addr_state] NVARCHAR(500), [dti] NVARCHAR(500), [delinq_2yrs] NVARCHAR(500), [earliest_cr_line] NVARCHAR(500),
    [inq_last_6mths] NVARCHAR(500), [mths_since_last_delinq] NVARCHAR(500), [mths_since_last_record] NVARCHAR(500),
    [open_acc] NVARCHAR(500), [pub_rec] NVARCHAR(500), [revol_bal] NVARCHAR(500), [revol_util] NVARCHAR(500),
    [total_acc] NVARCHAR(500), [initial_list_status] NVARCHAR(500), [out_prncp] NVARCHAR(500),
    [out_prncp_inv] NVARCHAR(500), [total_pymnt] NVARCHAR(500), [total_pymnt_inv] NVARCHAR(500),
    [total_rec_prncp] NVARCHAR(500), [total_rec_int] NVARCHAR(500), [total_rec_late_fee] NVARCHAR(500),
    [recoveries] NVARCHAR(500), [collection_recovery_fee] NVARCHAR(500), [last_pymnt_d] NVARCHAR(500),
    [last_pymnt_amnt] NVARCHAR(500), [next_pymnt_d] NVARCHAR(500), [last_credit_pull_d] NVARCHAR(500),
    [collections_12_mths_ex_med] NVARCHAR(500), [mths_since_last_major_derog] NVARCHAR(500),
    [policy_code] NVARCHAR(500), [application_type] NVARCHAR(500), [annual_inc_joint] NVARCHAR(500),
    [dti_joint] NVARCHAR(500), [verification_status_joint] NVARCHAR(500), [acc_now_delinq] NVARCHAR(500),
    [tot_coll_amt] NVARCHAR(500), [tot_cur_bal] NVARCHAR(500), [open_acc_6m] NVARCHAR(500),
    [open_act_il] NVARCHAR(500), [open_il_12m] NVARCHAR(500), [open_il_24m] NVARCHAR(500),
    [mths_since_rcnt_il] NVARCHAR(500), [total_bal_il] NVARCHAR(500), [il_util] NVARCHAR(500),
    [open_rv_12m] NVARCHAR(500), [open_rv_24m] NVARCHAR(500), [max_bal_bc] NVARCHAR(500), [all_util] NVARCHAR(500),
    [total_rev_hi_lim] NVARCHAR(500), [inq_fi] NVARCHAR(500), [total_cu_tl] NVARCHAR(500),
    [inq_last_12m] NVARCHAR(500), [acc_open_past_24mths] NVARCHAR(500), [avg_cur_bal] NVARCHAR(500),
    [bc_open_to_buy] NVARCHAR(500), [bc_util] NVARCHAR(500), [chargeoff_within_12_mths] NVARCHAR(500),
    [delinq_amnt] NVARCHAR(500), [mo_sin_old_il_acct] NVARCHAR(500), [mo_sin_old_rev_tl_op] NVARCHAR(500),
    [mo_sin_rcnt_rev_tl_op] NVARCHAR(500), [mo_sin_rcnt_tl] NVARCHAR(500), [mort_acc] NVARCHAR(500),
    [mths_since_recent_bc] NVARCHAR(500), [mths_since_recent_bc_dlq] NVARCHAR(500),
    [mths_since_recent_inq] NVARCHAR(500), [mths_since_recent_revol_delinq] NVARCHAR(500),
    [num_accts_ever_120_pd] NVARCHAR(500), [num_actv_bc_tl] NVARCHAR(500), [num_actv_rev_tl] NVARCHAR(500),
    [num_bc_sats] NVARCHAR(500), [num_bc_tl] NVARCHAR(500), [num_il_tl] NVARCHAR(500), [num_op_rev_tl] NVARCHAR(500),
    [num_rev_accts] NVARCHAR(500), [num_rev_tl_bal_gt_0] NVARCHAR(500), [num_sats] NVARCHAR(500),
    [num_tl_120dpd_2m] NVARCHAR(500), [num_tl_30dpd] NVARCHAR(500), [num_tl_90g_dpd_24m] NVARCHAR(500),
    [num_tl_op_past_12m] NVARCHAR(500), [pct_tl_nvr_dlq] NVARCHAR(500), [percent_bc_gt_75] NVARCHAR(500),
    [pub_rec_bankruptcies] NVARCHAR(500), [tax_liens] NVARCHAR(500), [tot_hi_cred_lim] NVARCHAR(500),
    [total_bal_ex_mort] NVARCHAR(500), [total_bc_limit] NVARCHAR(500), [total_il_high_credit_limit] NVARCHAR(500),
    [revol_bal_joint] NVARCHAR(500), [sec_app_earliest_cr_line] NVARCHAR(500), [sec_app_inq_last_6mths] NVARCHAR(500),
    [sec_app_mort_acc] NVARCHAR(500), [sec_app_open_acc] NVARCHAR(500), [sec_app_revol_util] NVARCHAR(500),
    [sec_app_open_act_il] NVARCHAR(500), [sec_app_num_rev_accts] NVARCHAR(500),
    [sec_app_chargeoff_within_12_mths] NVARCHAR(500), [sec_app_collections_12_mths_ex_med] NVARCHAR(500),
    [sec_app_mths_since_last_major_derog] NVARCHAR(500), [hardship_flag] NVARCHAR(500),
    [hardship_type] NVARCHAR(500), [hardship_reason] NVARCHAR(500), [hardship_status] NVARCHAR(500),
    [deferral_term] NVARCHAR(500), [hardship_amount] NVARCHAR(500), [hardship_start_date] NVARCHAR(500),
    [hardship_end_date] NVARCHAR(500), [payment_plan_start_date] NVARCHAR(500), [hardship_length] NVARCHAR(500),
    [hardship_dpd] NVARCHAR(500), [hardship_loan_status] NVARCHAR(500),
    [orig_projected_additional_accrued_interest] NVARCHAR(500), [hardship_payoff_balance_amount] NVARCHAR(500),
    [hardship_last_payment_amount] NVARCHAR(500), [disbursement_method] NVARCHAR(500),
    [debt_settlement_flag] NVARCHAR(500), [debt_settlement_flag_date] NVARCHAR(500),
    [settlement_status] NVARCHAR(500), [settlement_date] NVARCHAR(500), [settlement_amount] NVARCHAR(500),
    [settlement_percentage] NVARCHAR(500), [settlement_term] NVARCHAR(500)
);
GO

-- Import CSV into raw table

BULK INSERT raw_loans
FROM 'D:\Lending club SQL proj\dataset\loan.csv'
WITH
(
    FORMAT='CSV',
    FIRSTROW=2,
    FIELDQUOTE='"',
    FIELDTERMINATOR=',',
    ROWTERMINATOR='0x0a',
    CODEPAGE='65001',
    TABLOCK,
    MAXERRORS=1000
);

-- Verify Import

SELECT COUNT(*) AS TotalRows
FROM raw_loans;

SELECT TOP 10 *
FROM raw_loans;