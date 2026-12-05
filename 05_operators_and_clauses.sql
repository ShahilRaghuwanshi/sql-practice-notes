/*
====================================================================
SQL OPERATORS & QUERY STRUCTURE (CLAUSES)
====================================================================
Part 1: SQL Operators
  1. Arithmetic Operators (+, -, *, /, %)
  2. Comparison Operators (=, >, <, >=, <=, <>)
  3. Logical Operators    (AND, OR, BETWEEN, IN, NOT, LIKE)

Part 2: SQL Query Structure & Clauses
  SELECT column_name(s)
  FROM table_name
  WHERE condition
  GROUP BY column_name(s)
  HAVING condition
  ORDER BY column_name(s)
  LIMIT number;
====================================================================
*/

USE practice;

-- =================================================================
-- PART 1: OPERATORS IN SQL
-- =================================================================

DROP TABLE IF EXISTS customer;
CREATE TABLE customer (
    customer_id INT PRIMARY KEY,
    product_rate INT NOT NULL, 
    quantity INT
);

INSERT INTO customer VALUES 
    (1, 100, 3), 
    (2, 50, 4), 
    (3, 200, 5);

SELECT * FROM customer;

-- -----------------------------------------------------------------
-- 1. ARITHMETIC OPERATORS
-- -----------------------------------------------------------------
/*
+----------+-----------------------------------+

| Operator | Description                       |
+----------+-----------------------------------+

| +        | Addition                          |
| -        | Subtraction                       |
| *        | Multiplication                    |
| /        | Division                          |
| %        | Modulo (Remainder)                |
+----------+-----------------------------------+
*/

-- Question: Calculate the bill amount for each customer.
SELECT 
    customer_id, 
    product_rate, 
    quantity, 
    (product_rate * quantity) AS bill 
FROM customer;

-- -----------------------------------------------------------------
-- 2. COMPARISON OPERATORS
-- -----------------------------------------------------------------
/*
+----------+-----------------------------------+

| Operator | Description                       |
+----------+-----------------------------------+

| =        | Equal to                          |
| >        | Greater than                      |
| <        | Less than                         |
| >=       | Greater than or equal to          |
| <=       | Less than or equal to             |
| <>       | Not equal to                      |
+----------+-----------------------------------+
*/

-- Question: Find customers who bought 4 or more items.
SELECT * 
FROM customer
WHERE quantity >= 4;

-- -----------------------------------------------------------------
-- 3. LOGICAL OPERATORS
-- -----------------------------------------------------------------
/*
- AND     : True if both conditions are true
- OR      : True if at least one condition is true
- BETWEEN : Checks if a value is within an inclusive range
- IN      : Checks if a value matches any value in a list
- NOT     : Negates a condition
- LIKE    : Searches for a specified pattern in a column
*/

-- Question: Find customers with an even customer_id AND quantity >= 4.
SELECT * 
FROM customer
WHERE customer_id % 2 = 0 AND quantity >= 4;

-- OR, BETWEEN, IN, NOT examples:
SELECT * FROM customer WHERE product_rate >= 200 OR quantity >= 5;
SELECT * FROM customer WHERE product_rate BETWEEN 50 AND 150;
SELECT * FROM customer WHERE customer_id IN (1, 3);
SELECT * FROM customer WHERE customer_id NOT IN (2);

-- LIKE Operator (Pattern Matching)
SELECT * FROM student;

-- Students whose name contains the letter 'a'
SELECT * FROM student WHERE name LIKE '%a%'; 

-- Students whose name starts with the letter 'a'
SELECT * FROM student WHERE name LIKE 'a%'; 

-- Students whose name has 'a' as the second letter
SELECT * FROM student WHERE name LIKE '_a%'; 

-- =================================================================
-- PART 2: SQL QUERY STRUCTURE & CLAUSES
-- =================================================================

-- Drop child table first to avoid Foreign Key constraint errors
DROP TABLE IF EXISTS EMI_EMPLOYEE;
DROP TABLE IF EXISTS EMI_DEPARTMENT;

-- 1. Parent Table: EMI_DEPARTMENT
CREATE TABLE EMI_DEPARTMENT (
    DEPT_ID CHAR(2) PRIMARY KEY,
    DEPARTMENT VARCHAR(20),
    C_ID INT
);

INSERT INTO EMI_DEPARTMENT VALUES
    ('d1', 'HR', 1), 
    ('d2', 'Admin', 2), 
    ('d3', 'Finance', 3), 
    ('d4', 'Technical', 4), 
    ('d5', 'R and D', 1);

SELECT * FROM EMI_DEPARTMENT;

-- 2. Child Table: EMI_EMPLOYEE
CREATE TABLE EMI_EMPLOYEE (
    EMP_ID CHAR(2) PRIMARY KEY,
    NAME VARCHAR(20),
    SALARY INT,
    DEPT_ID CHAR(2),
    MNGR_ID CHAR(2),
    DOB DATE,
    FOREIGN KEY (DEPT_ID) REFERENCES EMI_DEPARTMENT(DEPT_ID)
);

INSERT INTO EMI_EMPLOYEE VALUES 
    ('e1', 'Arjun', 25000, 'd1', 'e3', '1982-01-11'),
    ('e2', 'Ted', 12000, 'd2', 'e3', '1976-06-21'),
    ('e3', 'Apurv', 20000, 'd3', 'e4', '1978-05-28'),
    ('e4', 'Manpreet', 25000, 'd1', 'e6', '1979-05-11'),
    ('e5', 'Dharamveer', 34000, 'd1', 'e6', '1982-01-15'),
    ('e6', 'Nitish', 23000, 'd1', 'e7', '1980-12-09');

-- Inserting Saurabh (Top Manager with NULL MNGR_ID)
INSERT INTO EMI_EMPLOYEE (EMP_ID, NAME, SALARY, DEPT_ID, DOB) 
VALUES ('e7', 'Saurabh', 67000, 'd4', '1978-03-04');

SELECT * FROM EMI_EMPLOYEE;

-- -----------------------------------------------------------------
-- 1. GROUP BY CLAUSE
-- Question: Find the number of employees in each department.
-- -----------------------------------------------------------------
SELECT 
    d.DEPARTMENT, 
    COUNT(e.EMP_ID) AS NO_OF_EMPLOYEE 
FROM EMI_DEPARTMENT d 
LEFT JOIN EMI_EMPLOYEE e 
    ON d.DEPT_ID = e.DEPT_ID
GROUP BY d.DEPARTMENT;

-- -----------------------------------------------------------------
-- 2. HAVING CLAUSE
-- Question: Filter departments having 2 or more employees.
-- Note: Standard SQL executes HAVING before SELECT, so column aliases 
-- like 'NO_OF_EMPLOYEE' should not be relied upon in HAVING; use COUNT(e.EMP_ID).
-- -----------------------------------------------------------------
SELECT 
    d.DEPARTMENT, 
    COUNT(e.EMP_ID) AS NO_OF_EMPLOYEE
FROM EMI_DEPARTMENT d 
LEFT JOIN EMI_EMPLOYEE e 
    ON d.DEPT_ID = e.DEPT_ID
GROUP BY d.DEPARTMENT
HAVING COUNT(e.EMP_ID) >= 2;

-- -----------------------------------------------------------------
-- 3. ORDER BY CLAUSE
-- Question: Sort departments by employee count in descending order.
-- Note: ORDER BY executes after SELECT, so aliases like 'NO_OF_EMPLOYEE' work here.
-- -----------------------------------------------------------------
SELECT 
    d.DEPARTMENT, 
    COUNT(e.EMP_ID) AS NO_OF_EMPLOYEE
FROM EMI_DEPARTMENT d 
LEFT JOIN EMI_EMPLOYEE e 
    ON d.DEPT_ID = e.DEPT_ID
GROUP BY d.DEPARTMENT
ORDER BY NO_OF_EMPLOYEE DESC;
