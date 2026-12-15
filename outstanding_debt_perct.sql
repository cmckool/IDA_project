SELECT *
FROM ida_historical_data
LIMIT 25
;

SELECT SUM(due_to_ida_usd)
FROM ida_historical_data
;


SELECT country_economy_code, country_economy, SUM(CAST(due_to_ida_usd AS DECIMAL(20,2))) AS outstanding_balance
FROM ida_historical_data
WHERE end_of_period = '11/30/2026'
GROUP BY country_economy_code, country_economy
ORDER BY outstanding_balance DESC
LIMIT 10
;


SELECT SUM(CAST(due_to_ida_usd AS DECIMAL(20,2)))
FROM ida_historical_data
WHERE end_of_period = '11/30/2026'
;

SELECT country_economy_code, country_economy, SUM(CAST(due_to_ida_usd AS DECIMAL(20,2))) AS outstanding_balance,
	(SELECT SUM(CAST(due_to_ida_usd AS DECIMAL(20,2)))
FROM ida_historical_data
WHERE end_of_period = '11/30/2026') AS total_debt

FROM ida_historical_data
WHERE end_of_period = '11/30/2026'
GROUP BY country_economy_code, country_economy
ORDER BY outstanding_balance DESC
LIMIT 10
;

WITH debt_summary AS (
SELECT country_economy_code, country_economy, SUM(CAST(due_to_ida_usd AS DECIMAL(20,2))) AS outstanding_balance,
	(SELECT SUM(CAST(due_to_ida_usd AS DECIMAL(20,2)))
FROM ida_historical_data
WHERE end_of_period = '11/30/2026') AS total_debt

FROM ida_historical_data
WHERE end_of_period = '11/30/2026'
GROUP BY country_economy_code, country_economy
)
SELECT *, ROUND((outstanding_balance / total_debt) * 100, 2) AS debt_perct
FROM debt_summary
ORDER BY outstanding_balance DESC
LIMIT 10
;

