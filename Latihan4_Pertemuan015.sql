SELECT AVG(OrderTotal) 
FROM ( 
SELECT SalesOrderID, SUM(LineTotal) as OrderTotal 
FROM SalesOrderDetail 
GROUP BY SalesOrderID 
) AS SubTable; 