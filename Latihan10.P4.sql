SELECT 
	soh.SalesOrderID, 
	calc.DaysDiff, 
	calc.Status 
FROM Sales.SalesOrderHeader AS soh 
CROSS APPLY ( 
SELECT DATEDIFF(day, OrderDate, ShipDate) AS DaysDiff, 
CASE WHEN DATEDIFF(day, OrderDate, ShipDate) > 7 THEN 
'Late' ELSE 'OnTime' END AS Status 
) AS calc; 