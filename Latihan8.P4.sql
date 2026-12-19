SELECT 
	ps.Name AS Subcategory, 
	top_products.Name, 
	top_products.ListPrice 
FROM Production.ProductSubcategory AS ps 
CROSS APPLY ( 
SELECT TOP(3) Name, ListPrice 
FROM Production.Product 
WHERE ProductSubcategoryID = ps.ProductSubcategoryID 
ORDER BY ListPrice DESC 
) AS top_products; 