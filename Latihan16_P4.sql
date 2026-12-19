SELECT TerritoryID, [North America], [Europe], [Pacific] 
INTO #SalesSummary 
FROM ( 
SELECT TerritoryID, st.Group AS Region, TotalDue 
FROM Sales.SalesOrderHeader soh 
JOIN Sales.SalesTerritory st ON soh.TerritoryID = st.TerritoryID 
) AS Src 
PIVOT ( 
SUM(TotalDue) FOR Region IN ([North America], [Europe], 
[Pacific]) 
) AS Pvt; 
SELECT * FROM #SalesSummary; -- Cek data 