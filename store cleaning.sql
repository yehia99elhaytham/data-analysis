-- SQL Assignment 1 - Store Sales Database
-- Complete Solution File
-- Date: August 22, 2025

-- ========================================
-- PART 1: CREATE DATABASE AND TABLES
-- ========================================

-- Optional: Create database
-- CREATE DATABASE StoreSalesDB;
-- USE StoreSalesDB;

-- 1. Create Customers Table
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    Phone VARCHAR(20),
    City VARCHAR(50)
);

-- 2. Create Categories Table
CREATE TABLE Categories (
    CategoryID INT PRIMARY KEY,
    CategoryName VARCHAR(100)
);

-- 3. Create Products Table
CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    UnitPrice DECIMAL(10,2),
    Stock INT,
    CategoryID INT,
    FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID)
);

-- 4. Create Orders Table
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    OrderDate DATE,
    CustomerID INT,
    TotalAmount DECIMAL(12,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- 5. Create OrderDetails Table
CREATE TABLE OrderDetails (
    OrderDetailID INT PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    UnitPrice DECIMAL(10,2),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

-- ========================================
-- PART 2: INSERT SAMPLE DATA (20 ROWS EACH)
-- ========================================

-- Insert Customers Data (20 rows)
INSERT INTO Customers VALUES 
(1, 'John', 'Smith', 'john.smith@email.com', '1234567890', 'New York'), 
(2, 'Emily', 'Johnson', 'emily.j@email.com', '2345678901', 'Chicago'), 
(3, 'Michael', 'Brown', 'm.brown@email.com', '3456789012', 'Los Angeles'), 
(4, 'Sophia', 'Davis', 'sophia.davis@email.com', '4567890123', 'Houston'), 
(5, 'Daniel', 'Wilson', 'daniel.w@email.com', '5678901234', 'Miami'), 
(6, 'Olivia', 'Martinez', 'olivia.m@email.com', '6789012345', 'Boston'), 
(7, 'James', 'Anderson', 'j.anderson@email.com', '7890123456', 'Seattle'), 
(8, 'Ava', 'Garcia', 'ava.garcia@email.com', '8901234567', 'Dallas'), 
(9, 'William', 'Thomas', 'will.t@email.com', '9012345678', 'Atlanta'), 
(10, 'Mia', 'Harris', 'mia.h@email.com', '1122334455', 'Orlando'), 
(11, 'Ethan', 'Clark', 'ethan.c@email.com', '2233445566', 'San Diego'), 
(12, 'Isabella', 'Lewis', 'isabella.l@email.com', '3344556677', 'San Francisco'), 
(13, 'Alexander', 'Young', 'alex.y@email.com', '4455667788', 'Denver'), 
(14, 'Charlotte', 'Walker', 'charlotte.w@email.com', '5566778899', 'Las Vegas'), 
(15, 'Benjamin', 'Hall', 'ben.h@email.com', '6677889900', 'Detroit'), 
(16, 'Amelia', 'Allen', 'amelia.a@email.com', '7788990011', 'Phoenix'), 
(17, 'Lucas', 'King', 'lucas.k@email.com', '8899001122', 'Philadelphia'), 
(18, 'Harper', 'Wright', 'harper.w@email.com', '9900112233', 'Salt Lake City'), 
(19, 'Henry', 'Scott', 'henry.s@email.com', '4455661122', 'Austin'), 
(20, 'Ella', 'Green', 'ella.g@email.com', '5566772233', 'Portland');

-- Insert Categories Data (20 rows)
INSERT INTO Categories VALUES 
(1, 'Beverages'), 
(2, 'Snacks'), 
(3, 'Dairy'), 
(4, 'Electronics'), 
(5, 'Stationery'), 
(6, 'Bakery'), 
(7, 'Frozen Foods'),
(8, 'Personal Care'), 
(9, 'Cleaning Supplies'), 
(10, 'Fruits'), 
(11, 'Vegetables'), 
(12, 'Meat'), 
(13, 'Seafood'), 
(14, 'Cereals'), 
(15, 'Condiments'), 
(16, 'Household'), 
(17, 'Books'), 
(18, 'Toys'), 
(19, 'Clothing'), 
(20, 'Sports Equipment');

-- Insert Products Data (20 rows)
INSERT INTO Products VALUES 
(1, 'Cola', 1.50, 100, 1), 
(2, 'Chips', 2.00, 50, 2), 
(3, 'Milk', 1.20, 80, 3), 
(4, 'Laptop', 800.00, 10, 4), 
(5, 'Notebook', 2.50, 200, 5), 
(6, 'Bread', 1.00, 150, 6), 
(7, 'Ice Cream', 3.50, 60, 7), 
(8, 'Shampoo', 5.00, 40, 8), 
(9, 'Detergent', 12.00, 25, 9), 
(10, 'Apple', 0.80, 120, 10), 
(11, 'Carrot', 0.60, 90, 11), 
(12, 'Chicken Breast', 7.50, 35, 12), 
(13, 'Salmon', 10.00, 20, 13), 
(14, 'Corn Flakes', 4.00, 50, 14), 
(15, 'Ketchup', 2.20, 70, 15),
(16, 'Vacuum Cleaner', 150.00, 15, 16), 
(17, 'Novel Book', 12.00, 100, 17), 
(18, 'Toy Car', 8.00, 80, 18), 
(19, 'T-Shirt', 15.00, 60, 19), 
(20, 'Football', 25.00, 30, 20);

-- Insert Orders Data (20 rows)
INSERT INTO Orders VALUES 
(1, '2025-01-05', 1, 30.00), 
(2, '2025-01-07', 2, 120.00), 
(3, '2025-01-10', 3, 15.00), 
(4, '2025-01-12', 4, 800.00), 
(5, '2025-01-15', 5, 12.00), 
(6, '2025-01-16', 6, 50.00), 
(7, '2025-01-18', 7, 90.00), 
(8, '2025-01-20', 8, 60.00), 
(9, '2025-01-22', 9, 40.00), 
(10, '2025-01-23', 10, 10.00), 
(11, '2025-01-24', 11, 25.00), 
(12, '2025-01-25', 12, 75.00), 
(13, '2025-01-26', 13, 140.00), 
(14, '2025-01-27', 14, 55.00), 
(15, '2025-01-28', 15, 20.00), 
(16, '2025-01-29', 16, 110.00), 
(17, '2025-01-30', 17, 18.00), 
(18, '2025-01-31', 18, 95.00), 
(19, '2025-02-01', 19, 210.00), 
(20, '2025-02-02', 20, 15.00);

-- Insert OrderDetails Data (20 rows)
INSERT INTO OrderDetails VALUES
(1, 1, 1, 10, 1.50), 
(2, 1, 2, 5, 2.00), 
(3, 2, 4, 1, 800.00), 
(4, 2, 5, 10, 2.50), 
(5, 3, 3, 10, 1.20), 
(6, 4, 4, 1, 800.00), 
(7, 5, 10, 15, 0.80), 
(8, 6, 6, 20, 1.00), 
(9, 6, 7, 5, 3.50), 
(10, 7, 8, 3, 5.00), 
(11, 8, 9, 2, 12.00), 
(12, 9, 11, 25, 0.60), 
(13, 10, 10, 5, 0.80), 
(14, 11, 12, 2, 7.50), 
(15, 12, 13, 3, 10.00), 
(16, 13, 14, 4, 4.00), 
(17, 14, 15, 5, 2.20), 
(18, 15, 17, 1, 12.00), 
(19, 16, 19, 2, 15.00), 
(20, 17, 20, 1, 25.00);

-- ========================================
-- PART 3: PRACTICE QUESTIONS SOLUTIONS
-- ========================================

-- Question 1: Insert a new customer with your own details
INSERT INTO Customers VALUES 
(21, 'Ahmed', 'Hassan', 'ahmed.hassan@email.com', '1234567890', 'Cairo');

-- Question 2: Update the phone number of a customer who lives in Chicago
UPDATE Customers 
SET Phone = '9876543210' 
WHERE City = 'Chicago';

-- Question 3: Delete a customer who lives in Las Vegas
DELETE FROM Customers 
WHERE City = 'Las Vegas';

-- Question 4: Insert a new product under the Electronics category
INSERT INTO Products VALUES 
(21, 'Smartphone', 650.00, 25, 4);

-- Question 5: Reduce the stock of Cola by 5 units after a sale
UPDATE Products 
SET Stock = Stock - 5 
WHERE ProductName = 'Cola';

-- Question 6: Increase the price of Milk from 1.20 to 1.50
UPDATE Products 
SET UnitPrice = 1.50 
WHERE ProductName = 'Milk';

-- Question 7: Delete an order detail where the product is Novel Book
DELETE FROM OrderDetails 
WHERE ProductID = (SELECT ProductID FROM Products WHERE ProductName = 'Novel Book');

-- Question 8: Insert a new order for an existing customer from Miami
INSERT INTO Orders VALUES 
(21, '2025-08-22', 5, 0.00);  -- TotalAmount will be updated after adding order details

-- Question 9: Insert multiple products into the OrderDetails table for the new order
INSERT INTO OrderDetails VALUES
(21, 21, 1, 3, 1.50),  -- 3 Cola
(22, 21, 2, 2, 2.00),  -- 2 Chips
(23, 21, 10, 5, 0.80); -- 5 Apples

-- Question 10: Update the total amount of an order after inserting new order details
UPDATE Orders 
SET TotalAmount = (
    SELECT SUM(Quantity * UnitPrice) 
    FROM OrderDetails 
    WHERE OrderID = 21
) 
WHERE OrderID = 21;

-- Question 11: Select all records from Customers
SELECT * FROM Customers;

-- Question 12: Display FirstName and City from Customers
SELECT FirstName, City FROM Customers;

-- Question 13: Find all products priced above 20
SELECT * FROM Products 
WHERE UnitPrice > 20;

-- Question 14: List customers from "Chicago"
SELECT * FROM Customers 
WHERE City = 'Chicago';

-- Question 15: Show products where stock < 50
SELECT * FROM Products 
WHERE Stock < 50;

-- Question 16: Show all categories alphabetically
SELECT * FROM Categories 
ORDER BY CategoryName ASC;

-- Question 17: Get all orders placed in 2025
SELECT * FROM Orders 
WHERE YEAR(OrderDate) = 2025;

-- Question 18: Display emails of customers with last name "Smith"
SELECT Email FROM Customers 
WHERE LastName = 'Smith';

-- ========================================
-- BONUS: USEFUL QUERIES FOR DATABASE MANAGEMENT
-- ========================================

-- View table structures
-- DESCRIBE Customers;
-- DESCRIBE Categories;
-- DESCRIBE Products;
-- DESCRIBE Orders;
-- DESCRIBE OrderDetails;

-- Total sales by customer
SELECT c.FirstName, c.LastName, SUM(o.TotalAmount) as TotalSales
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerID, c.FirstName, c.LastName
ORDER BY TotalSales DESC;

-- Most popular products
SELECT p.ProductName, SUM(od.Quantity) as TotalQuantitySold
FROM Products p
JOIN OrderDetails od ON p.ProductID = od.ProductID
GROUP BY p.ProductID, p.ProductName
ORDER BY TotalQuantitySold DESC;

-- Sales by category
SELECT cat.CategoryName, SUM(od.Quantity * od.UnitPrice) as CategorySales
FROM Categories cat
JOIN Products p ON cat.CategoryID = p.CategoryID
JOIN OrderDetails od ON p.ProductID = od.ProductID
GROUP BY cat.CategoryID, cat.CategoryName
ORDER BY CategorySales DESC;

-- ========================================
-- EXECUTION NOTES:
-- 1. Run CREATE TABLE statements first
-- 2. Then run INSERT statements in order
-- 3. Execute practice questions one by one
-- 4. Use transactions for complex operations
-- 5. Always backup before DELETE operations
-- ========================================