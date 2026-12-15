SELECT country_economy, SUM(CAST(due_to_ida_usd AS DECIMAL(20,2))) AS outstanding_balance 
FROM ida_historical_data 
WHERE end_of_period = '11/30/2026' 
GROUP BY country_economy 
ORDER BY outstanding_balance DESC
LIMIT 10
;

SELECT *
FROM ida_historical_data
;
