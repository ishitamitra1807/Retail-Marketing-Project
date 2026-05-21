INSERT INTO OnlineRetailClean
SELECT DISTINCT
    InvoiceNo,
    StockCode,
    Description,
    TRY_CAST(Quantity AS INT),
    TRY_CAST(InvoiceDate AS DATETIME),
    TRY_CAST(UnitPrice AS DECIMAL(10,2)),
    TRY_CAST(CustomerID AS INT),
    Country
FROM OnlineRetail
WHERE
    CustomerID IS NOT NULL
    AND CustomerID <> ''
    AND TRY_CAST(Quantity AS INT) > 0
    AND TRY_CAST(UnitPrice AS DECIMAL(10,2)) > 0
    AND TRY_CAST(InvoiceDate AS DATETIME) IS NOT NULL
    AND InvoiceNo NOT LIKE 'C%';