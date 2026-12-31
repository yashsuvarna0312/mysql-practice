-- Day 04: UPDATE, DELETE, LIKE, LIMIT, ORDER BY and GROUP BY
-- Requires the classicmodels sample database.
USE classicmodels;

SELECT * FROM customers;

-- UPDATE changes matching records. This example changes customer 103.
UPDATE customers
SET creditLimit = 51000
WHERE customerNumber = 103;

SELECT * FROM customers WHERE customerNumber = 103;

-- DELETE example is commented out to avoid accidental data loss.
-- DELETE FROM customers WHERE customerNumber = 103;

-- LIKE pattern matching
SELECT * FROM customers WHERE customerName LIKE 'a%';
SELECT * FROM customers WHERE customerName LIKE '%gifts%';
SELECT * FROM customers WHERE customerName LIKE '%g%';
SELECT * FROM customers WHERE customerName LIKE '%e';

-- LIMIT
SELECT * FROM customers LIMIT 10;

-- ORDER BY
SELECT * FROM customers ORDER BY creditLimit ASC LIMIT 10;
SELECT * FROM customers ORDER BY creditLimit DESC LIMIT 10;
SELECT * FROM customers ORDER BY customerName ASC;
SELECT * FROM customers ORDER BY customerName DESC;

-- GROUP BY
SELECT country
FROM customers
GROUP BY country;

SELECT country, COUNT(*) AS total_customers
FROM customers
GROUP BY country;
