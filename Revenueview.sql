
CREATE VIEW RetailSalesView AS
SELECT *,
       Quantity * UnitPrice AS Revenue
FROM OnlineRetailClean;

