WITH SalesStats AS ( 
SELECT SalesPersonID, SUM(TotalDue) as TotalSales 
FROM SalesOrder 
WHERE SalesPersonID IS NOT NULL 
GROUP BY SalesPersonID 
) 
SELECT * FROM SalesStats WHERE TotalSales > 1000000; 