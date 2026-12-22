USE retail_rfm;

DROP TABLE IF EXISTS rfm;

CREATE TABLE rfm AS
SELECT
    CustomerID,
    DATEDIFF((SELECT DATE(MAX(InvoiceDate)) + INTERVAL 1 DAY FROM sales),
             DATE(MAX(InvoiceDate))) AS Recency,
    COUNT(DISTINCT Invoice)          AS Frequency,
    ROUND(SUM(Revenue), 2)           AS Monetary
FROM sales
GROUP BY CustomerID;

SELECT COUNT(*) AS customers, MIN(Recency), MAX(Recency),
       MAX(Frequency), MAX(Monetary)
FROM rfm;