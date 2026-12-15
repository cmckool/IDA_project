SELECT
    country_economy,
    SUM(CAST(due_to_ida_usd AS DECIMAL(20,2))) AS outstanding_balance,
    SUM(CAST(repaid_to_ida_usd AS DECIMAL(20,2))) AS total_repaid,
    SUM(CAST(disbursed_amount_usd AS DECIMAL(20,2))) AS total_disbursed,
    SUM(CAST(undisbursed_amount_usd AS DECIMAL(20,2))) AS total_undisbursed,
    ROUND(SUM(CAST(repaid_to_ida_usd AS DECIMAL(20,2))) / NULLIF(SUM(CAST(disbursed_amount_usd AS DECIMAL(20,2))), 0) * 100, 2) AS repayment_perct
FROM ida_historical_data
WHERE end_of_period = '11/30/2026'
GROUP BY country_economy
HAVING outstanding_balance > 1000000000
ORDER BY repayment_perct DESC
;