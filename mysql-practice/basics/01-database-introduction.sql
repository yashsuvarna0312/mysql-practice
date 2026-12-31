-- Day 01: Database and table introduction
-- MySQL practice: CREATE DATABASE, SHOW DATABASES, USE, CREATE TABLE, INSERT, SELECT

CREATE DATABASE IF NOT EXISTS cwpc901;
SHOW DATABASES;

USE cwpc901;

CREATE TABLE IF NOT EXISTS employee (
    id INT,
    name VARCHAR(100),
    job_id VARCHAR(100),
    salary INT,
    city VARCHAR(100)
);

-- View the table structure and records
DESCRIBE employee;
SELECT * FROM employee;

-- Insert sample employee records
INSERT INTO employee (id, name, job_id, salary, city)
VALUES
    (101, 'Joy', 'A1001', 56000, 'Mumbai'),
    (102, 'Ramesh', 'A1002', 57000, 'Pune');

SELECT * FROM employee;

-- Optional cleanup (uncomment only when you want to delete the practice database)
-- DROP DATABASE cwpc901;
