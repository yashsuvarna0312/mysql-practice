-- Day 05: DISTINCT, constraints, foreign keys and HAVING
-- Requires the classicmodels sample database for the first and final examples.
USE classicmodels;

SELECT DISTINCT country
FROM customers;

-- Create a separate practice database for primary and foreign key examples.
CREATE DATABASE IF NOT EXISTS ecom;
USE ecom;

CREATE TABLE IF NOT EXISTS Customers (
    CustomerID INT PRIMARY KEY,
    Name VARCHAR(50),
    City VARCHAR(50),
    email VARCHAR(100) UNIQUE
);

CREATE TABLE IF NOT EXISTS Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    CONSTRAINT fk_orders_customer
        FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- Insert the parent customer before inserting the related order.
INSERT INTO Customers (CustomerID, Name, City, email)
VALUES (1, 'Joy', 'Mumbai', 'joy@example.com');

INSERT INTO Orders (OrderID, CustomerID, OrderDate)
VALUES (101, 1, '2025-01-12');

SELECT * FROM Customers;
SELECT * FROM Orders;

-- HAVING filters groups after aggregation.
-- Example using classicmodels:
USE classicmodels;

SELECT country, SUM(creditLimit) AS total_credit
FROM customers
GROUP BY country
HAVING SUM(creditLimit) > 500000;

-- The original practice also referred to a Sales table that was not created.
-- Add a Sales table and sample data before practising HAVING on Sales.
