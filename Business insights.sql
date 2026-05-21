-- customers per segments
SELECT
    CustomerSegment,
    COUNT(*) AS Customers
FROM CustomerSegments
GROUP BY CustomerSegment;

-- revenue per segment
SELECT
    CustomerSegment,
    ROUND(SUM(Monetary),2) AS Revenue
FROM CustomerSegments
GROUP BY CustomerSegment
ORDER BY Revenue DESC;

-- top customers
SELECT TOP 20 *
FROM CustomerSegments
ORDER BY Monetary DESC;