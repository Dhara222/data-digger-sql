CREATE DATABASE ECommerce;
USE ECommerce;
CREATE TABLE Customers (
    CustomerID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Address VARCHAR(200)
);

CREATE TABLE Orders (
    OrderID INT AUTO_INCREMENT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID)
    REFERENCES Customers(CustomerID)
);

CREATE TABLE Products (
    ProductID INT AUTO_INCREMENT PRIMARY KEY,
    ProductName VARCHAR(100),
    Price DECIMAL(10,2),
    Stock INT
);

CREATE TABLE OrderDetails (
    OrderDetailID INT AUTO_INCREMENT PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    SubTotal DECIMAL(10,2),
    FOREIGN KEY (OrderID)
    REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID)
    REFERENCES Products(ProductID)
);
SHOW TABLES;

USE ECommerce;
SHOW TABLES;

INSERT INTO Customers
(Name, Email, Address)
VALUES
('Alice', 'alice@gmail.com', 'Bhuj'),
('Rahul', 'rahul@gmail.com', 'Ahmedabad'),
('Priya', 'priya@gmail.com', 'Surat'),
('Amit', 'amit@gmail.com', 'Rajkot'),
('Neha', 'neha@gmail.com', 'Gandhinagar');

SELECT * FROM Customers;

SELECT * FROM Customers
WHERE Name = 'Alice';

SELECT * FROM Customers;

INSERT INTO Orders
(CustomerID, OrderDate, TotalAmount)
VALUES
(1, '2026-12-01', 56600),
(2, '2026-12-01', 15000),
(3, '2026-11-28', 2800),
(4, '2026-11-25', 2000),
(5, '2026-11-20', 55000);

SELECT * FROM Orders;

INSERT INTO Products
(ProductName, Price, Stock)
VALUES
('Laptop', 55000, 10),
('Mobile', 15000, 20),
('Keyboard', 800, 30),
('Mouse', 500, 0),
('Headphones', 2000, 15);

SELECT * FROM Products;

INSERT INTO OrderDetails
(OrderID, ProductID, Quantity, SubTotal)
VALUES
(1, 1, 1, 55000),
(1, 3, 2, 1600),
(2, 2, 1, 15000),
(3, 3, 1, 800),
(3, 5, 1, 2000),
(4, 5, 1, 2000),
(5, 1, 1, 55000);

SELECT * FROM OrderDetails;

USE ECommerce;

UPDATE Customers
SET Address = 'Mumbai'
WHERE CustomerID = 1;

SELECT * FROM customers;

DELETE FROM OrderDetails
WHERE OrderID IN (
    SELECT OrderID FROM Orders
    WHERE CustomerID = 5
);

DELETE FROM Orders
WHERE CustomerID = 5;

DELETE FROM Customers
WHERE CustomerID = 5;

SELECT * FROM Customers;

SELECT * FROM Products
ORDER BY Price DESC;

SELECT * FROM Products
WHERE Price > 1000
ORDER BY Price DESC;

SELECT * FROM Products
WHERE Price BETWEEN 500 AND 2000;

SELECT * FROM Products
WHERE ProductName IN ('Laptop', 'Mouse');

SELECT * FROM Products
WHERE ProductName LIKE 'M%';

SELECT * FROM Products 
WHERE Price > 1000 AND Stock > 10;

SELECT * FROM Products
WHERE Price > 1000 OR Stock = 0;

SELECT * FROM Products 
WHERE NOT ProductName = 'Mouse';

SELECT DISTINCT Price
FROM Products;

SELECT DISTINCT Price
FROM Products;

SELECT COUNT(*) FROM Products;

SELECT SUM(Price)
FROM Products;

SELECT AVG(Price)
FROM Products;

SELECT MAX(Price)
FROM Products;

SELECT MIN(Price)
FROM Products;

SELECT
    ProductID,
    SUM(Quantity) AS TotalSold
FROM OrderDetails
GROUP BY ProductID;

SELECT
    ProductID,
    SUM(Quantity) AS TotalSold
FROM OrderDetails
GROUP BY ProductID
HAVING SUM(Quantity) > 1;

SELECT
    Orders.OrderID,
    Customers.Name,
    Orders.OrderDate,
    Orders.TotalAmount
FROM Orders
INNER JOIN Customers
ON Orders.CustomerID = Customers.CustomerID;

SELECT
    Products.ProductName,
    OrderDetails.OrderID,
    OrderDetails.Quantity
FROM Products
LEFT JOIN OrderDetails
ON Products.ProductID = OrderDetails.ProductID;

SELECT * FROM Products;

SELECT
    Products.ProductName,
    OrderDetails.OrderID,
    OrderDetails.Quantity
FROM Products
RIGHT JOIN OrderDetails
ON Products.ProductID = OrderDetails.ProductID;

SELECT *
FROM Products
WHERE Price > (
    SELECT AVG(Price)
    FROM Products
);

SELECT *
FROM Products
WHERE ProductID IN (
    SELECT ProductID
    FROM OrderDetails
);

SELECT *
FROM Products
WHERE ProductID NOT IN (
    SELECT ProductID
    FROM OrderDetails
);

SELECT *
FROM Products P
WHERE EXISTS (
    SELECT 1
    FROM OrderDetails OD
    WHERE OD.ProductID = P.ProductID
);

SELECT *
FROM Products P
WHERE NOT EXISTS (
    SELECT 1
    FROM OrderDetails OD
    WHERE OD.ProductID = P.ProductID
);

SELECT
    ProductName,
    Price,
    CASE
        WHEN Price >= 10000 THEN 'Expensive'
        WHEN Price >= 1000 THEN 'Medium'
        ELSE 'Cheap'
    END AS PriceCategory
FROM Products;

SELECT Name AS PersonName
FROM Customers

UNION

SELECT ProductName
FROM Products;

SELECT Name AS PersonName
FROM Customers

UNION ALL

SELECT ProductName
FROM Products;

CREATE VIEW ProductDetails AS
SELECT
    ProductID,
    ProductName,
    Price,
    Stock
FROM Products;

SELECT * FROM ProductDetails;

SELECT *
FROM ProductDetails
WHERE Price > 1000;

CREATE INDEX idx_product_name
ON Products(ProductName);

SELECT *
FROM Products
WHERE ProductName = 'Laptop';

SHOW INDEX FROM Products;

SELECT
    MAX(TotalAmount) AS HighestAmount,
    MIN(TotalAmount) AS LowestAmount,
    AVG(TotalAmount) AS AverageAmount
FROM Orders;

SELECT *
FROM Customers
WHERE Name = 'Alice';

SELECT *
FROM Orders
WHERE CustomerID = 1;

UPDATE Orders
SET TotalAmount = 57000
WHERE OrderID = 1;

SELECT *
FROM Orders
WHERE OrderID = 5;

SELECT *
FROM Orders
WHERE OrderDate >= DATE_SUB(CURDATE(), INTERVAL 30 DAY);

SELECT
    MAX(TotalAmount) AS HighestAmount,
    MIN(TotalAmount) AS LowestAmount,
    AVG(TotalAmount) AS AverageAmount
FROM Orders;

UPDATE Products
SET Price = 16000
WHERE ProductID = 2;

SELECT *
FROM Products
WHERE Stock = 0;

DELETE FROM Products
WHERE ProductID = 4
AND Stock = 0;

SELECT *
FROM OrderDetails
WHERE OrderID = 1;

SELECT SUM(SubTotal) AS TotalRevenue
FROM OrderDetails;

SELECT
    P.ProductID,
    P.ProductName,
    SUM(OD.Quantity) AS TotalSold
FROM Products P
JOIN OrderDetails OD
ON P.ProductID = OD.ProductID
GROUP BY P.ProductID, P.ProductName
ORDER BY TotalSold DESC
LIMIT 3;

SELECT
    ProductID,
    COUNT(*) AS TimesSold
FROM OrderDetails
WHERE ProductID = 3
GROUP BY ProductID;

SELECT COUNT(*) AS TotalCustomers FROM Customers;

SELECT COUNT(*) AS TotalOrders FROM Orders;

SELECT COUNT(*) AS TotalProducts FROM Products;

SELECT COUNT(*) AS TotalOrderDetails FROM OrderDetails;