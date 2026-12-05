/*
====================================================================
OPERATORS IN SQL
====================================================================
Types of SQL Operators covered in this script:
1. Arithmetic Operators (+, -, *, /, %)
2. Comparison Operators (=, >, <, >=, <=, <>)
3. Logical Operators    (AND, OR, BETWEEN, IN, NOT, LIKE)
====================================================================
*/

USE practice;

-- =================================================================
-- DATABASE & TABLE SETUP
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

-- =================================================================
-- 1. ARITHMETIC OPERATORS
-- =================================================================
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

-- Question: Calculate the total bill amount for each customer.
SELECT 
    customer_id, 
    product_rate, 
    quantity, 
    (product_rate * quantity) AS bill_amount 
FROM customer;

-- =================================================================
-- 2. COMPARISON OPERATORS
-- =================================================================
/*
+----------+-----------------------------------+

| Operator | Description                       |
+----------+-----------------------------------+

| =        | Equal to                          |
| >        | Greater than                      |
| <        | Less than                         |
| >=       | Greater than or equal to          |
| <=       | Less than or equal to             |
| <> or != | Not equal to                      |
+----------+-----------------------------------+
*/

-- Question: Find customers who bought 4 or more items.
SELECT * 
FROM customer
WHERE quantity >= 4;

-- =================================================================
-- 3. LOGICAL OPERATORS
-- =================================================================
/*
- AND     : True if all conditions separated by AND are true
- OR      : True if any of the conditions separated by OR is true
- BETWEEN : True if the operand is within a range (inclusive)
- IN      : True if the operand matches any value in a list
- NOT     : Displays a record if the condition is NOT true
- LIKE    : Searches for a specified pattern in a column
*/

-- 3a. AND Operator
-- Question: Find customers with an even customer_id AND quantity >= 4.
SELECT * 
FROM customer
WHERE customer_id % 2 = 0 AND quantity >= 4;

-- 3b. OR Operator
-- Question: Find customers who bought items worth >= 200 OR quantity >= 5.
SELECT * 
FROM customer
WHERE product_rate >= 200 OR quantity >= 5;

-- 3c. BETWEEN Operator
-- Question: Find customers with product_rate between 50 and 150.
SELECT * 
FROM customer
WHERE product_rate BETWEEN 50 AND 150;

-- 3d. IN & NOT IN Operators
-- Question: Find customers whose ID is 1 or 3.
SELECT * 
FROM customer
WHERE customer_id IN (1, 3);

-- Question: Find customers whose ID is NOT 2.
SELECT * 
FROM customer
WHERE customer_id NOT IN (2);

-- 3e. LIKE Operator (Pattern Matching)
-- Wildcards: '%' (zero, one, or multiple characters) | '_' (single character)

SELECT * FROM student;

-- Find students whose name contains the letter 'a' anywhere
SELECT * FROM student WHERE name LIKE '%a%'; 

-- Find students whose name starts with the letter 'a'
SELECT * FROM student WHERE name LIKE 'a%'; 

-- Find students whose name has 'a' as the second letter
SELECT * FROM student WHERE name LIKE '_a%';
