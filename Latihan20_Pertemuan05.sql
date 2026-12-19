SELECT Name, ListPrice, 
NTILE(4) OVER(ORDER BY ListPrice) as PriceQuartile 
FROM Product 
WHERE ListPrice > 0;