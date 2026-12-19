SELECT SalesOrderID, TotalDue, 
LAG(TotalDue, 1, 0) OVER(ORDER BY SalesOrderID) as 
PreviousOrderAmt, 
TotalDue - LAG(TotalDue, 1, 0) OVER(ORDER BY SalesOrderID) as 
Diff 
FROM SalesOrder;