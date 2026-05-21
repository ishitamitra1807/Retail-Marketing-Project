WITH rfm_base AS (
SELECT
    CustomerID,
    DATEDIFF
    ( DAY,
    MAX(InvoiceDate),
        '2011-12-10') AS Recency,
    COUNT(DISTINCT InvoiceNo) AS Frequency,
    ROUND(SUM(Quantity * UnitPrice),2) AS Monetary
FROM OnlineRetailClean
GROUP BY CustomerID
)
SELECT *
FROM rfm_base;