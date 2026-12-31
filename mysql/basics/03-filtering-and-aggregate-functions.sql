-- Day 03: Filtering and aggregate functions
-- Requires the classicmodels sample database.
USE classicmodels;

SHOW TABLES;
SELECT * FROM customers;

-- WHERE and comparison operators
SELECT * FROM customers WHERE country = 'USA';
SELECT customerName, city, creditLimit, country
FROM customers
WHERE country = 'USA';

SELECT customerName, city, creditLimit, country
FROM customers
WHERE creditLimit > 100000;

SELECT customerName, city, creditLimit, country
FROM customers
WHERE creditLimit < 50000;

SELECT customerName, city, creditLimit, country
FROM customers
WHERE creditLimit = 0;

-- AND and OR
SELECT customerName, city, creditLimit, country
FROM customers
WHERE creditLimit = 0 AND country = 'Germany';

SELECT customerName, city, creditLimit, country
FROM customers
WHERE creditLimit = 0 OR country = 'Germany';

-- Calculated column with an alias
SELECT customerName, city, country, creditLimit,
       creditLimit + 1000 AS updated_credit_limit
FROM customers
WHERE creditLimit = 0;

-- Aggregate functions
SELECT COUNT(creditLimit) AS zero_credit_count
FROM customers
WHERE creditLimit = 0;

SELECT COUNT(customerName) AS usa_customer_count
FROM customers
WHERE country = 'USA';

SELECT SUM(creditLimit) AS usa_total_credit
FROM customers
WHERE country = 'USA';

SELECT *
FROM customers
WHERE creditLimit BETWEEN 50000 AND 100000;
