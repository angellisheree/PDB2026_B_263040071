SELECT 
	ps.Name AS Subcategory, 
	top_products.Name 
FROM Production.ProductSubcategory AS ps
OUTER APPLY ( 
SELECT TOP(3) Name 
FROM Production.Product 
WHERE ProductSubcategoryID = ps.ProductSubcategoryID 
ORDER BY ListPrice DESC 
) AS top_products; 