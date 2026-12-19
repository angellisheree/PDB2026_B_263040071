SELECT 
pc.Name AS CategoryName, 
TopProds.ProductName, 
TopProds.TotalQty, 
CatStats.GrandTotalSales 
FROM Production.ProductCategory AS pc -- Join untuk mendapatkan total sales kategori

JOIN ( 
SELECT pc.ProductCategoryID, SUM(od.LineTotal) AS GrandTotalSales 
FROM Production.ProductCategory pc 
JOIN Production.ProductSubcategory ps ON pc.ProductCategoryID = 
ps.ProductCategoryID 
JOIN Production.Product p ON ps.ProductSubcategoryID = 
p.ProductSubcategoryID 
JOIN Sales.SalesOrderDetail od ON p.ProductID = od.ProductID 
GROUP BY pc.ProductCategoryID 
) AS CatStats ON pc.ProductCategoryID = CatStats.ProductCategoryID -- Apply untuk Top 2 Produk 
CROSS APPLY ( 
SELECT TOP(2) p.Name AS ProductName, SUM(od.OrderQty) AS TotalQty 
FROM Production.ProductSubcategory ps 
JOIN Production.Product p ON ps.ProductSubcategoryID = 
p.ProductSubcategoryID 
JOIN Sales.SalesOrderDetail od ON p.ProductID = od.ProductID 
WHERE ps.ProductCategoryID = pc.ProductCategoryID 
GROUP BY p.Name 
ORDER BY TotalQty DESC 
) AS TopProds; 