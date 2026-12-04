
/*
====================================================================
JOINS AND SET OPERATORS IN SQL
====================================================================
A JOIN clause is used to combine rows from two or more tables, 
based on a related column between them.

Types of Joins:
1. INNER JOIN
2. LEFT JOIN
3. RIGHT JOIN
4. FULL JOIN (simulated via UNION in MySQL)
5. SELF JOIN
6. CROSS JOIN

Set Operators:
- UNION
- UNION ALL
====================================================================
*/

USE practice;

-- =================================================================
-- DATABASE & TABLES SETUP
-- =================================================================

DROP TABLE IF EXISTS student;
CREATE TABLE student (
    id INT PRIMARY KEY,
    name VARCHAR(20), 
    course_id INT
);

INSERT INTO student VALUES
    (1, 'Jenny', 1), 
    (2, 'Preety', 2), 
    (3, 'Soham', 1), 
    (4, 'Harry', NULL), 
    (5, 'Robert', 3), 
    (6, 'Lisa', NULL);

DROP TABLE IF EXISTS course;
CREATE TABLE course (
    course_id INT PRIMARY KEY,
    name VARCHAR(20),
    duration INT
);

INSERT INTO course VALUES
    (1, 'BTech', 4), 
    (2, 'BCA', 3), 
    (3, 'BSC', 3), 
    (4, 'MBA', 2);

SELECT * FROM student;
SELECT * FROM course;


-- =================================================================
-- 1. INNER JOIN
-- Selects only the rows where there is a match in both tables.
-- =================================================================
SELECT s.id, s.name AS student_name, c.name AS course_name, c.duration
FROM student s 
INNER JOIN course c 
    ON s.course_id = c.course_id;


-- =================================================================
-- 2. LEFT JOIN (LEFT OUTER JOIN)
-- Returns all rows from the left table (student), and the matched 
-- rows from the right table (course). Unmatched rows return NULL.
-- =================================================================
SELECT * 
FROM student s 
LEFT JOIN course c 
    ON s.course_id = c.course_id;


-- =================================================================
-- 3. RIGHT JOIN (RIGHT OUTER JOIN)
-- Returns all rows from the right table (course), and the matched 
-- rows from the left table (student). Unmatched rows return NULL.
-- =================================================================
SELECT * 
FROM student s 
RIGHT JOIN course c 
    ON s.course_id = c.course_id;


-- =================================================================
-- 4. FULL JOIN (FULL OUTER JOIN)
-- Combines the results of both LEFT JOIN and RIGHT JOIN.
-- Note: MySQL does not support FULL OUTER JOIN directly, so we use UNION.
-- =================================================================
SELECT * FROM student s LEFT JOIN course c ON s.course_id = c.course_id
UNION 
SELECT * FROM student s RIGHT JOIN course c ON s.course_id = c.course_id;


-- =================================================================
-- 5. SELF JOIN
-- A regular join where a table is joined with itself.
-- =================================================================

DROP TABLE IF EXISTS employee;
CREATE TABLE employee (
    emp_id VARCHAR(10) PRIMARY KEY,
    name VARCHAR(20), 
    mngr_id VARCHAR(10)
);

INSERT INTO employee VALUES
    ('E1', 'Ben', 'E2'),
    ('E2', 'Kevin', 'E3'), 
    ('E3', 'Isabella', 'E1'),
    ('E4', 'Robert', 'E6'), 
    ('E5', 'Lisa', 'E1'), 
    ('E6', 'Daisy', NULL);

SELECT * FROM employee;

-- 5a. Self Join using INNER JOIN (Default)
SELECT e1.emp_id, e1.name AS employee_name, e1.mngr_id, e2.name AS manager_name 
FROM employee e1 
JOIN employee e2 
    ON e1.mngr_id = e2.emp_id;

-- 5b. Self Join using LEFT JOIN (Includes employees with no manager)
SELECT e1.emp_id, e1.name AS employee_name, e1.mngr_id, e2.name AS manager_name 
FROM employee e1 
LEFT JOIN employee e2 
    ON e1.mngr_id = e2.emp_id;

-- 5c. Self Join using RIGHT JOIN
SELECT e1.emp_id, e1.name AS employee_name, e1.mngr_id, e2.name AS manager_name 
FROM employee e1 
RIGHT JOIN employee e2 
    ON e1.mngr_id = e2.emp_id;

-- 5d. Self Join using FULL JOIN
SELECT e1.emp_id, e1.name AS employee_name, e1.mngr_id, e2.name AS manager_name 
FROM employee e1 LEFT JOIN employee e2 ON e1.mngr_id = e2.emp_id
UNION 
SELECT e1.emp_id, e1.name AS employee_name, e1.mngr_id, e2.name AS manager_name 
FROM employee e1 RIGHT JOIN employee e2 ON e1.mngr_id = e2.emp_id;


-- =================================================================
-- 6. CROSS JOIN
-- Returns the Cartesian product (all possible combinations) of both tables.
-- =================================================================
SELECT * FROM student s CROSS JOIN course c;
-- Alternative implicit syntax:
-- SELECT * FROM student s, course c;


-- =================================================================
-- 7. SET OPERATORS: UNION & UNION ALL
-- =================================================================

/*
Conditions for UNION / UNION ALL:
1. Every SELECT statement must have the same number of columns.
2. The columns must have similar/compatible data types.
3. The columns in every SELECT statement must be in the same order.
*/

-- UNION: Combines result sets and removes duplicate values (returns distinct rows).
SELECT name FROM student
UNION
SELECT name FROM employee;

-- UNION ALL: Combines result sets and keeps all duplicate values.
SELECT name FROM student
UNION ALL
SELECT name FROM employee;
