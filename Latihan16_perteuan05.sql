SELECT SalesOrderID, OrderDate, 
ROW_NUMBER() OVER(ORDER BY OrderDate DESC) as Urutan 
FROM SalesOrder; 