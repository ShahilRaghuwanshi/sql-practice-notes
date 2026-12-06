/*
====================================================================
SUBQUERIES IN SQL
====================================================================
- A subquery (nested query) is a query embedded within another SQL query.
- Subqueries must be enclosed in parentheses: ( ).
- Use single-row operators (=, >, <, >=, <=, <>) with single-row subqueries.
- Use multiple-row operators (IN, NOT IN, ANY, ALL) with multiple-row subqueries.
- Typically, ORDER BY cannot be used inside a subquery (unless paired with LIMIT).

Structure:
  SELECT column_name(s)          -- Outer / Parent Query
  FROM table_name
  WHERE column_name OPERATOR (
      SELECT column_name         -- Inner / Child Query
      FROM table_name
      WHERE condition
  );

Types of Subqueries covered in this script:
1. Single-Row Subquery
2. Multiple-Row Subquery
3. Correlated Subquery (in WHERE and SELECT clauses)
====================================================================
*/

USE practice;

-- =================================================================
-- 1. SINGLE-ROW SUBQUERY
-- =================================================================
/*
- Returns only ONE row and ONE column to the outer query.
- Uses single-row comparison operators (=, >, <, >=, <=, <>).
*/

DROP TABLE IF EXISTS employee2;
DROP TABLE IF EXISTS department;

CREATE TABLE employee2 (
    id INT PRIMARY KEY,
    name VARCHAR(20),
    dep_id INT
);

INSERT INTO employee2 VALUES 
    (1, 'ram', 1), 
    (2, 'abc', 2), 
    (3, 'def', 2), 
    (4, 'ijk', 3);

CREATE TABLE department (
    dep_id INT PRIMARY KEY,
    name VARCHAR(20)
);

INSERT INTO department VALUES 
    (1, 'HR'), 
    (2, 'R and D'), 
    (3, 'Technical');

SELECT * FROM employee2;
SELECT * FROM department;

-- Question: Find all employees who belong to the 'R and D' department.

-- Hardcoding dep_id = 2 (Not recommended)
SELECT * FROM employee2 WHERE dep_id = 2;

-- Using Single-Row Subquery (Recommended)
SELECT * 
FROM employee2
WHERE dep_id = (
    SELECT dep_id 
    FROM department 
    WHERE name = 'R and D'
);

-- =================================================================
-- 2. MULTIPLE-ROW SUBQUERY
-- =================================================================
/*
- Returns MORE THAN ONE row to the outer query.
- Uses multiple-row operators such as IN, NOT IN, ANY, ALL.
*/

-- Question: Find all employees who belong to either 'HR' or 'R and D' department.
SELECT * 
FROM employee2
WHERE dep_id IN (
    SELECT dep_id 
    FROM department 
    WHERE name = 'R and D' OR name = 'HR'
);

-- -----------------------------------------------------------------
-- Classic Interview Question: Second Highest Salary
-- -----------------------------------------------------------------
/*
Sample Table: employee3
+--------+----------+--------+---------+

| Emp_id | Name     | Salary | Mngr_id |
+--------+----------+--------+---------+

| 1      | Jenny    | 10000  | 5       |
| 2      | Ben      | 50000  | 3       |
| 3      | Teren    | 15000  | 4       |
| 4      | Isabella | 50000  | 5       |
| 5      | John     | 70000  | NULL    |
+--------+----------+--------+---------+
*/

DROP TABLE IF EXISTS employee3;
CREATE TABLE employee3 (
    Emp_id INT PRIMARY KEY,
    Name VARCHAR(20),
    Salary INT, 
    Mngr_id INT
);

INSERT INTO employee3 VALUES
    (1, 'Jenny', 10000, 5), 
    (2, 'Ben', 50000, 3), 
    (3, 'Teren', 15000, 4), 
    (4, 'Isabella', 50000, 5), 
    (5, 'John', 70000, NULL);

-- Step 1: Find the second highest salary amount (50,000)
SELECT MAX(Salary) AS second_highest_salary 
FROM employee3
WHERE Salary NOT IN (
    SELECT MAX(Salary) FROM employee3
);

-- Step 2: Find the employee(s) earning that second highest salary
SELECT Emp_id, Name, Salary 
FROM employee3
WHERE Salary = (
    SELECT MAX(Salary) 
    FROM employee3
    WHERE Salary < (SELECT MAX(Salary) FROM employee3)
);

-- =================================================================
-- 3. CORRELATED SUBQUERY
-- =================================================================
/*
- A correlated subquery refers to a column from the outer query.
- It executes repeatedly—once for each row processed by the outer query.
*/

-- Example 3a: Correlated Subquery in WHERE clause
-- Question: Find employees whose salary is higher than their manager's salary.
SELECT e.Emp_id, e.Name, e.Salary, e.Mngr_id
FROM employee3 e 
WHERE e.Salary > (
    SELECT m.Salary  
    FROM employee3 m  
    WHERE e.Mngr_id = m.Emp_id
);

-- Example 3b: Correlated Subquery in SELECT clause
-- Question: Show each employee's name along with their manager's name.
/*
Sample Table: emp
+--------+--------+---------+

| EMP_ID | NAME   | MNGR_ID |
+--------+--------+---------+

| 1      | John   | 2       |
| 2      | Ben    | 1       |
| 3      | Tannin | 2       |
+--------+--------+---------+
*/

DROP TABLE IF EXISTS emp;
CREATE TABLE emp (
    EMP_ID INT PRIMARY KEY,
    NAME VARCHAR(20),
    MNGR_ID INT
);

INSERT INTO emp VALUES
    (1, 'John', 2), 
    (2, 'Ben', 1), 
    (3, 'Tannin', 2);

SELECT * FROM emp;

-- ANSWER:
SELECT 
    e.NAME AS EMPLOYEE_NAME, 
    (
        SELECT m.NAME 
        FROM emp m 
        WHERE e.MNGR_ID = m.EMP_ID
    ) AS MANAGER_NAME 
FROM emp e;
