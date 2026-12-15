SELECT
    country_economy,
    SUM(CAST(undisbursed_amount_usd AS DECIMAL(20,2))) AS total_undisbursed
FROM ida_historical_data
WHERE end_of_period = '11/30/2026'
GROUP BY country_economy
ORDER BY total_undisbursed DESC
LIMIT 10;


SELECT
    country_economy,
    SUM(CAST(original_principal_amount_usd AS DECIMAL(20,2))) AS total_approved,
    SUM(CAST(cancelled_amount_usd AS DECIMAL(20,2))) AS total_cancelled,
    SUM(CAST(disbursed_amount_usd AS DECIMAL(20,2))) AS total_disbursed,
    SUM(CAST(undisbursed_amount_usd AS DECIMAL(20,2))) AS total_undisbursed,
    ROUND((SUM(CAST(disbursed_amount_usd AS DECIMAL(20,2))) / (SUM(CAST(original_principal_amount_usd AS DECIMAL(20,2))) - SUM(CAST(cancelled_amount_usd AS DECIMAL(20,2))))) * 100,2) AS disbursement_rate

FROM ida_historical_data
WHERE end_of_period = '11/30/2026'
GROUP BY country_economy
HAVING total_undisbursed > 500000000 AND disbursement_rate < 80
ORDER BY total_undisbursed DESC;






SELECT
    country_economy,
    COUNT(*) AS total_credits,
    ROUND(AVG(
        DATEDIFF(
            STR_TO_DATE(effective_date_most_recent, '%m/%d/%Y'),
            STR_TO_DATE(board_approval_date, '%m/%d/%Y')
        )
    ), 2) AS avg_days_to_effectiveness
FROM ida_historical_data
WHERE end_of_period = '11/30/2026'
    AND board_approval_date IS NOT NULL
    AND effective_date_most_recent IS NOT NULL
    AND board_approval_date != ''
    AND effective_date_most_recent != ''
    AND STR_TO_DATE(effective_date_most_recent, '%m/%d/%Y')
        >= STR_TO_DATE(board_approval_date, '%m/%d/%Y')
GROUP BY country_economy
ORDER BY avg_days_to_effectiveness DESC
LIMIT 20;