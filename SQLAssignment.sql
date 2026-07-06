------------------------------------------------------
--						PART 1
------------------------------------------------------
-- Q1
CREATE DATABASE TechZoneDB

-- Q2
USE TechZoneDB;

-- Products table
CREATE TABLE Products (
	ProductID INT PRIMARY KEY,
	ProductName VARCHAR(255) NOT NULL,
	Category VARCHAR(50) NOT NULL,
	Price DECIMAL,
	StockQuantity INT
);

-- Customers table
CREATE TABLE Customers (
	CustomerID INT PRIMARY KEY,
	FirstName VARCHAR(50) NOT NULL,
	LastName VARCHAR(50),
	Email NVARCHAR(50) NOT NULL,
	RegistrationDate DATETIME NOT NULL
);

-- Orders table
CREATE TABLE Orders (
	OrderID INT PRIMARY KEY,
	CustomerID INT NOT NULL,
	ProductID INT NOT NULL,
	OrderDate DATETIME NOT NULL,
	Quantity INT,
	FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
	FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);


------------------------------------------------------
--						PART 2
------------------------------------------------------
-- Q1
-- inserting into Products
INSERT INTO Products (
	ProductID, 
	ProductName, 
	Category, 
	Price, 
	StockQuantity)
VALUES
	(1, 'MacBook Pro', 'Laptop', 1200.00, 10),
	(2, 'iPhone 17', 'Phone', 999.00, 20),
	(3, 'Dell XPS', 'Laptop', 1100.00, 8),
	(4, 'Samsung S25', 'Phone', 850.00, 15),
	(5, 'Sony Headphones', 'Audio', 200.00, 50);

-- select * from Products;

-- Q2
--inserting into Customers
INSERT INTO Customers (
	CustomerID, 
	FirstName, 
	LastName, 
	Email, 
	RegistrationDate)
VALUES
	(1, 'John', 'Doe', 'john@mail.com', '2026-01-10'),
	(2, 'Jane', 'Smith', 'jane@mail.com', '2026-02-15'),
	(3, 'Alice', 'Brown', 'alice@mail.com', '2026-03-20'),
	(4, 'Bob', 'White', 'bob@mail.com', '2026-04-05');

-- select * from Customers

-- Q3
-- inserting into Orders
INSERT INTO Orders (
	OrderID,
	CustomerID,
	ProductID,
	OrderDate,
	Quantity)
VALUES
	(1, 1, 1, '2026-05-01', 1),
	(2, 2, 2, '2026-05-03', 2),
	(3, 3, 5, '2026-05-07', 1),
	(4, 4, 3, '2026-05-10', 1), 
	(5, 1, 4, '2026-05-15', 1);

-- select * from Orders;


------------------------------------------------------
--						PART 3
------------------------------------------------------
-- Q1
UPDATE Products
SET Price = Price + 50
WHERE ProductID = 2;

-- Q2
UPDATE Products
SET StockQuantity = StockQuantity - 5
WHERE ProductID = 5;

-- Q3
DELETE FROM Orders 
WHERE CustomerID = 3;


------------------------------------------------------
--						PART 4
------------------------------------------------------
-- Q1
SELECT 
	CONCAT(C.FirstName, ' ', C.LastName) as FullName, 
	P.ProductName, 
	O.OrderDate
FROM Orders  O
LEFT JOIN Customers C
	ON O.CustomerID = C.CustomerID
LEFT JOIN Products P
	ON P.ProductID = O.ProductID;

-- Q2
-- using CTE instead of subquery
WITH LaptopInfo AS(
	SELECT ProductID, ProductName, Price
	FROM Products
	WHERE Category = 'Laptop'
)
SELECT SUM(L.Price * O.Quantity) AS TotalRevenue
FROM Orders O
JOIN LaptopInfo L
ON O.ProductID = L.ProductID;

-- Q3
SELECT 
	CONCAT(C.FirstName,' ', C.LastName) AS CustomerName,
	SUM(O.Quantity) AS TotalQuantity
FROM Orders O
LEFT JOIN Customers C
	ON C.CustomerID = O.CustomerID
GROUP BY CONCAT(C.FirstName,' ', C.LastName)
ORDER BY TotalQuantity DESC;


------------------------------------------------------
--						PART 5
------------------------------------------------------
-- Q1
CREATE VIEW HighValueProducts 
AS
SELECT * 
FROM Products 
WHERE Price > 1000;

-- select * from HighValueProducts

-- Q2
CREATE PROCEDURE RegisterCustomer
	@CustomerID INT,
	@FirstName VARCHAR(50),
	@LastName VARCHAR(50),
	@Email NVARCHAR(50)
AS
BEGIN
	INSERT INTO Customers (
		CustomerID,
		FirstName,
		LastName,
		Email,
		RegistrationDate)
	VALUES
		(@CustomerID, @FirstName, @LastName, @Email, GETDATE());

	SELECT * FROM Customers;
END;

--EXEC RegisterCustomer 
--	@CustomerID = 5,
--	@FirstName = 'Atiqur',
--	@LastName = 'Rahman',
--	@Email = 'atik@test.com'
