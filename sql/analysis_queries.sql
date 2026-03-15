/* FINTECH TRANSACTION FAILURE ANALYSIS */

DROP TABLE IF EXISTS Fintech_Transaction_Failure_Analysis;
CREATE TABLE IF NOT EXISTS Fintech_Transaction_Failure_Analysis(
	txn_id VARCHAR(20),
	user_id VARCHAR(20),
	txn_date DATE,
	amount INT,
	status VARCHAR(20),
	payment_method VARCHAR(20),
	hour INT
	);

SELECT * FROM Fintech_Transaction_Failure_Analysis;


-- 1 : Overall Failure Rate 
SELECT 
	COUNT(*) AS total_transactions,
	SUM(CASE 
			WHEN status = 'FAILED' THEN 1 ELSE 0 END) AS total_failed,
	ROUND(SUM(CASE 
			WHEN status = 'FAILED' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS failure_rate_pct 
FROM fintech_transaction_failure_analysis;

-- 2 : Failures Count by payment method
SELECT payment_method,
	   COUNT(*) AS failed_txns
FROM fintech_transaction_failure_analysis
WHERE status = 'FAILED'
GROUP BY payment_method
ORDER BY failed_txns DESC;

-- 3 : Failure Rate by payment method
SELECT payment_method,
	   COUNT(*) AS total_transactions,
	SUM(CASE 
			WHEN status = 'FAILED' THEN 1 ELSE 0 END) AS total_failed,
	ROUND(SUM(CASE 
			WHEN status = 'FAILED' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS failure_rate_pct 
FROM fintech_transaction_failure_analysis
GROUP BY payment_method
ORDER BY failure_rate_pct DESC;

-- 4 : Failure by hour
SELECT EXTRACT(HOUR FROM txn_date::"timestamp") AS hours,
	   COUNT(*) AS Total,
	   SUM(CASE 
			WHEN status = 'FAILED' THEN 1 ELSE 0 END) AS failed,
	ROUND(SUM(CASE 
			WHEN status = 'FAILED' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS failure_rate_pct 
FROM fintech_transaction_failure_analysis
GROUP BY hours
ORDER BY failed DESC
LIMIT 1;

-- Method2
SELECT DATE_PART('hour', txn_date::"timestamp") AS hours,
       COUNT(*) AS failures
FROM fintech_transaction_failure_analysis
WHERE status = 'FAILED'
GROUP BY hours
ORDER BY failures DESC
LIMIT 1;

-- 5 : Contribution to Total Failures
SELECT payment_method,
	SUM(CASE 
			WHEN status = 'FAILED' THEN 1 ELSE 0 END) AS failed_count,
	ROUND(SUM(CASE 
			WHEN status = 'FAILED' THEN 1 ELSE 0 END) * 100.0 / 
			(SELECT SUM(CASE WHEN status = 'FAILED' THEN 1 ELSE 0 END)
			FROM fintech_transaction_failure_analysis), 2) AS contribution_pct 
FROM fintech_transaction_failure_analysis
GROUP BY payment_method
ORDER BY contribution_pct DESC;

-- 6 : Monthly Trend
SELECT
    DATE_TRUNC('month', txn_date::timestamp) AS month,
	ROUND(
		SUM(CASE WHEN status = 'FAILED' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS failed_rate_pct
FROM fintech_transaction_failure_analysis
GROUP BY month
ORDER BY month;


