-- Day 02: Tables and constraints
-- Topics: PRIMARY KEY, AUTO_INCREMENT, UNIQUE, TRUNCATE, DROP

CREATE DATABASE IF NOT EXISTS cwpc93;
USE cwpc93;

CREATE TABLE IF NOT EXISTS employee (
    id INT,
    name VARCHAR(50),
    salary INT,
    dob DATE,
    dept ENUM('sales', 'hr', 'it', 'other'),
    city VARCHAR(50)
);

INSERT INTO employee (id, name, salary, dob, dept, city)
VALUES
    (101, 'Joy', 45000, '2000-02-23', 'hr', 'Mumbai'),
    (102, 'Neev', 45000, '2000-02-23', 'sales', 'Mumbai'),
    (103, 'Riya', 45000, '2000-02-23', 'it', 'Mumbai'),
    (104, 'Toy', 45000, '2000-02-23', 'sales', 'Mumbai');

SELECT * FROM employee;

-- PRIMARY KEY: uniquely identifies each row
CREATE TABLE IF NOT EXISTS employee1 (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    salary INT,
    dob DATE,
    dept ENUM('sales', 'hr', 'it', 'other'),
    city VARCHAR(50)
);

INSERT INTO employee1 (id, name, salary, dob, dept, city)
VALUES
    (101, 'Joy', 45000, '2000-02-23', 'hr', 'Mumbai'),
    (102, 'Neev', 45000, '2000-02-23', 'sales', 'Mumbai'),
    (103, 'Riya', 45000, '2000-02-23', 'it', 'Mumbai'),
    (104, 'Toy', 45000, '2000-02-23', 'sales', 'Mumbai');

-- AUTO_INCREMENT and UNIQUE
CREATE TABLE IF NOT EXISTS employee2 (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50),
    salary INT,
    dob DATE,
    dept ENUM('sales', 'hr', 'it', 'other'),
    city VARCHAR(50),
    email VARCHAR(100) UNIQUE
);

INSERT INTO employee2 (name, salary, dob, dept, city, email)
VALUES
    ('Joy', 45000, '2000-02-23', 'hr', 'Mumbai', 'joy@example.com'),
    ('Neev', 45000, '2000-02-23', 'sales', 'Mumbai', 'neev@example.com'),
    ('Riya', 45000, '2000-02-23', 'it', 'Mumbai', 'riya@example.com'),
    ('Toy', 45000, '2000-02-23', 'sales', 'Mumbai', 'toy@example.com');

SELECT * FROM employee2;

-- TRUNCATE removes all rows but keeps the table structure.
-- Uncomment only when you want to empty the practice table:
-- TRUNCATE TABLE employee2;

-- DROP removes the table itself. Uncomment only when needed:
-- DROP TABLE employee2;
