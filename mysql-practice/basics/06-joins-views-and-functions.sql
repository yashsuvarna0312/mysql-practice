-- Day 06: JOINs, views, aggregate functions and string functions
-- This file creates its own sample database and later uses classicmodels.

CREATE DATABASE IF NOT EXISTS cwpc9090;
USE cwpc9090;

CREATE TABLE IF NOT EXISTS Customers (
    CustomerID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10, 2)
);

INSERT INTO Customers (CustomerID, FirstName, LastName, Email)
VALUES
    (1, 'Pankaj', 'Sharma', 'pankaj@example.com'),
    (2, 'Nishant', 'Patel', 'nishant@example.com'),
    (3, 'Kiran', 'Desai', 'kiran@example.com'),
    (4, 'Tanvi', 'Mehta', 'tanvi@example.com'),
    (5, 'Kritek', 'Singh', 'kritek@example.com'),
    (7, 'Pooja', 'Jain', 'pooja@example.com');

INSERT INTO Orders (OrderID, CustomerID, OrderDate, TotalAmount)
VALUES
    (101, 1, '2023-01-15', 250.00),
    (102, 2, '2023-02-20', 120.50),
    (103, 3, '2023-03-10', 320.75),
    (104, 1, '2023-04-05', 175.25),
    (105, 4, '2023-05-12', 210.00),
    (106, 6, '2023-10-12', 850.00);

SELECT * FROM Customers;
SELECT * FROM Orders;

-- INNER JOIN returns matching rows from both tables.
SELECT c.FirstName, c.Email, o.OrderID, o.TotalAmount, o.OrderDate
FROM Customers AS c
INNER JOIN Orders AS o ON c.CustomerID = o.CustomerID;

-- LEFT JOIN returns every customer and any matching order.
SELECT c.FirstName, c.Email, o.OrderID, o.TotalAmount, o.OrderDate
FROM Customers AS c
LEFT JOIN Orders AS o ON c.CustomerID = o.CustomerID;

-- RIGHT JOIN returns every order and any matching customer.
SELECT c.FirstName, c.Email, o.OrderID, o.TotalAmount, o.OrderDate
FROM Customers AS c
RIGHT JOIN Orders AS o ON c.CustomerID = o.CustomerID;

-- MySQL does not have a native FULL OUTER JOIN.
-- UNION combines LEFT JOIN and RIGHT JOIN results to simulate it.
SELECT c.FirstName, c.Email, o.OrderID, o.TotalAmount, o.OrderDate
FROM Customers AS c
LEFT JOIN Orders AS o ON c.CustomerID = o.CustomerID
UNION
SELECT c.FirstName, c.Email, o.OrderID, o.TotalAmount, o.OrderDate
FROM Customers AS c
RIGHT JOIN Orders AS o ON c.CustomerID = o.CustomerID;

-- Create and query a view.
CREATE OR REPLACE VIEW joinhub AS
SELECT c.FirstName, c.Email, o.OrderID, o.TotalAmount, o.OrderDate
FROM Customers AS c
LEFT JOIN Orders AS o ON c.CustomerID = o.CustomerID
UNION
SELECT c.FirstName, c.Email, o.OrderID, o.TotalAmount, o.OrderDate
FROM Customers AS c
RIGHT JOIN Orders AS o ON c.CustomerID = o.CustomerID;

SELECT * FROM joinhub;

-- Aggregate and string functions using classicmodels.
-- Import the classicmodels sample database before running this section.
USE classicmodels;

SELECT COUNT(*) AS customer_count FROM customers;
SELECT AVG(creditLimit) AS average_credit FROM customers;
SELECT MIN(creditLimit) AS minimum_credit FROM customers;
SELECT MAX(creditLimit) AS maximum_credit FROM customers;

SELECT CONCAT(contactFirstName, ' ', contactLastName) AS full_name
FROM customers;

SELECT UPPER(contactFirstName) FROM customers;
SELECT LOWER(contactFirstName) FROM customers;
SELECT LEFT(contactFirstName, 3) FROM customers;
SELECT RIGHT(contactFirstName, 5) FROM customers;
SELECT contactFirstName, LENGTH(contactFirstName) FROM customers;
SELECT TRIM(contactFirstName), LENGTH(TRIM(contactFirstName)) FROM customers;
SELECT REPLACE(city, 'ars', 'qq') AS city_replaced FROM customers;
SELECT LTRIM(city) AS city_ltrimmed FROM customers;
SELECT RTRIM(city) AS city_rtrimmed FROM customers;

-- MySQL equivalents for functions from other SQL dialects:
SELECT LOCATE('a', city) AS position_of_a FROM customers;
SELECT REPEAT('abc', 3) AS repeated_string;
SELECT contactFirstName,
       INSERT(contactFirstName, 3, 4, '34333') AS modified_first_name
FROM customers;

SELECT SUBSTRING(contactFirstName, 3, 4) AS first_name_part
FROM customers;

SELECT REVERSE(city) FROM customers;
SELECT creditLimit, FORMAT(creditLimit, 2) FROM customers;
SELECT creditLimit, CONCAT('$', FORMAT(creditLimit, 2)) AS formatted_credit
FROM customers;
SELECT ASCII('A') AS ascii_value;
