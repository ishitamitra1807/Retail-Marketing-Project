WITH rfm_base AS (
SELECT
    CustomerID,
    DATEDIFF(DAY,MAX(InvoiceDate),
        '2011-12-10') AS Recency,
    COUNT(DISTINCT InvoiceNo) AS Frequency,
    ROUND(SUM(Quantity * UnitPrice),2) AS Monetary
FROM OnlineRetailClean
GROUP BY CustomerID
),
rfm_scores AS (

SELECT *,
NTILE(5) OVER (ORDER BY Recency DESC) AS R_Score,
NTILE(5) OVER (ORDER BY Frequency) AS F_Score,
NTILE(5) OVER (ORDER BY Monetary) AS M_Score
FROM rfm_base
)

SELECT *,
CASE
WHEN R_Score >= 4
    AND F_Score >= 4
    AND M_Score >= 4
THEN 'Champions'

WHEN F_Score >= 4
THEN 'Loyal Customers'

WHEN M_Score >= 4
THEN 'Big Spenders'

WHEN R_Score <= 2
THEN 'At Risk'

ELSE 'Regular Customers'
END AS CustomerSegment
INTO CustomerSegments
FROM rfm_scores;