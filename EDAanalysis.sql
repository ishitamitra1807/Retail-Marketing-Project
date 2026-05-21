-- Total Revenue
SELECT
    ROUND(SUM(Revenue),2) AS TotalRevenue
FROM RetailSalesView;

--Total Customers
SELECT
    COUNT(DISTINCT CustomerID) AS TotalCustomers
FROM RetailSalesView;

--Total Orders
SELECT
    COUNT(DISTINCT InvoiceNo) AS TotalOrders
FROM RetailSalesView;

-- Top Countries by Revenue
SELECT TOP 10
    Country,
    ROUND(SUM(Revenue),2) AS Revenue
FROM RetailSalesView
GROUP BY Country
ORDER BY Revenue DESC;

-- Top selling products
SELECT TOP 10
    Description,
    SUM(Quantity) AS UnitsSold
FROM RetailSalesView
GROUP BY Description
ORDER BY UnitsSold DESC;
