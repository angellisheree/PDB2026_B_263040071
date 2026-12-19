WITH Sales23 AS ( 
SELECT SUM(TotalDue) as Total FROM SalesOrder WHERE 
YEAR(OrderDate) = 2023 
), Sales24 AS ( 
SELECT SUM(TotalDue) as Total FROM SalesOrder WHERE 
YEAR(OrderDate) = 2024 
) 
SELECT Sales23.Total as Sales2023, Sales24.Total as Sales2024 
FROM Sales23, Sales24; 