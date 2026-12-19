SELECT TerritoryID, RegionName, SalesAmount 
FROM #SalesSummary 
UNPIVOT ( SalesAmount FOR RegionName IN ([North America], [Europe], 
[Pacific]) 
) AS Unpvt; 