SELECT Name, Color, ListPrice 
FROM Production.Product 
WHERE Color = 'Red';
SELECT Name, ListPrice 
FROM Production.Product 
WHERE ListPrice > 1000; 
SELECT Name, Color, ListPrice 
FROM Production.Product 
WHERE Color = 'Black' AND ListPrice > 500; 
SELECT Name, Color 
FROM Production.Product 
WHERE Color IN ('Red', 'Blue', 'Black'); -- Cara lain: WHERE Color = 'Red' OR Color = 'Blue' OR Color = 
'Black'

SELECT Name, ProductNumber 
FROM Production.Product 
WHERE Name LIKE '%Road%'; 

