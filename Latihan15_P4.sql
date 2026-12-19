-- Query yang "Salah" / Tidak Optimal 
SELECT * FROM Sales.SalesOrderHeader 
PIVOT (SUM(TotalDue) FOR YEAR(OrderDate) IN ([2011])) AS pvt 

