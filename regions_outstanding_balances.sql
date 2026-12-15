SELECT COUNT(DISTINCT(region))
FROM ida_historical_data
;

SELECT region, SUM(CAST(due_to_ida_usd AS DECIMAL(20,2))) AS outstanding_balance
FROM ida_historical_data
WHERE end_of_period = '11/30/2026'
GROUP BY region
ORDER BY outstanding_balance DESC
LIMIT 10
;



