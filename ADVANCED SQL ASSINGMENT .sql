-- QUESTION 1

WITH HighPrice AS (
    SELECT * FROM Products WHERE Price > 2000
)
SELECT * FROM HighPrice;

-- QUESTION 2

CREATE VIEW SimpleView AS
SELECT ProductID, ProductName, Price FROM Products;

-- QUESTION 3

-- Stored procedures:
-- 	Reduce repeated code
-- 	Improve performance (pre-compiled)
-- 	Provide security (restrict direct table access)
-- 	Maintain business logic centrally
-- 	Reduce network traffic

-- QUESTION 4

-- riggers automatically execute when INSERT, UPDATE, or DELETE events occur.

-- Purpose:
--  Maintain audit logs 
-- 	Enforce rules
-- 	Automatic backup
-- Use case: Automatically store deleted product data into an achive table of recovery.

-- QUESTION 5

-- Data modelling defines structure and relationships of data. Normalization removes redundancy and ensures consistency.

-- Benefits:
-- 	Prevents duplicate data
-- 	Saves storage
-- 	Improves accuracy
-- 	Makes updates easier

-- QUESTION 6

WITH RevenueCTE AS (
    SELECT p.ProductID,
           p.ProductName,
           SUM(p.Price * s.Quantity) AS Revenue
    FROM Products p
    JOIN Sales s ON p.ProductID = s.ProductID
    GROUP BY p.ProductID, p.ProductName
)
SELECT * FROM RevenueCTE
WHERE Revenue > 3000;

-- QUESTION 7

CREATE VIEW vw_CategorySummary AS
SELECT Category,
       COUNT(*) AS TotalProducts,
       AVG(Price) AS AveragePrice
FROM Products
GROUP BY Category;

-- QUESTION 8

CREATE VIEW vw_ProductBasic AS
SELECT ProductID, ProductName, Price
FROM Products;

UPDATE vw_ProductBasic
SET Price = 1500
WHERE ProductID = 1;

-- QUESTION 9

DELIMITER $$

CREATE PROCEDURE GetProductsByCategory(IN cat VARCHAR(50))
BEGIN
    SELECT * FROM Products
    WHERE Category = cat;
END $$

DELIMITER ;

CALL GetProductsByCategory('Electronics');

-- QUESTION 10

CREATE TABLE ProductArchive (
    ProductID INT,
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    Price DECIMAL(10,2),
    DeletedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DELIMITER $$

CREATE TRIGGER trg_ProductDelete
AFTER DELETE ON Products
FOR EACH ROW
BEGIN
    INSERT INTO ProductArchive(ProductID, ProductName, Category, Price)
    VALUES (OLD.ProductID, OLD.ProductName, OLD.Category, OLD.Price);
END $$

DELIMITER ;




