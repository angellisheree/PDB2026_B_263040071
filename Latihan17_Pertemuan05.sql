SELECT TerritoryID, SalesPersonID, SalesYTD, 
RANK() OVER(PARTITION BY TerritoryID ORDER BY SalesYTD DESC) 
as RankWilayah 
FROM SalesPerson; 