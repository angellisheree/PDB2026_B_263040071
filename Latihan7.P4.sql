SELECT 
	od.SalesOrderID, 
	sop.CardType 
FROM Sales.SalesOrderDetail AS od 
JOIN Sales.SpecialOfferProduct AS sop 
	ON od.ProductID = sop.ProductID 
	AND od.SpecialOfferID = sop.SpecialOfferID; 