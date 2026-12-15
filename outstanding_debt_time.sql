SELECT *
FROM ida_historical_data
LIMIT 20
;



SELECT end_of_period, SUM(CAST(due_to_ida_usd AS DECIMAL(20,2))) AS outstanding_balance
FROM ida_historical_data
GROUP BY end_of_period
ORDER BY STR_TO_DATE(end_of_period, '%m/%d/%Y') ASC
;


WITH outstanding_end_of_period AS (
SELECT end_of_period, SUM(CAST(due_to_ida_usd AS DECIMAL(20,2))) AS outstanding_balance
FROM ida_historical_data
GROUP BY end_of_period
ORDER BY STR_TO_DATE(end_of_period, '%m/%d/%Y')
)
SELECT
	end_of_period,
    outstanding_balance,
    LAG(outstanding_balance) OVER (
		ORDER BY STR_TO_DATE(end_of_period, '%m/%d/%Y') ASC
	) AS previous_balance
FROM outstanding_end_of_period
;


