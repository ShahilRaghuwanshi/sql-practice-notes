/*
====================================================================
VIEWS, INDEXING, AND CASE STATEMENTS IN SQL
====================================================================
Topics covered in this script:
1. Views (Virtual Tables & CRUD Operations)
2. Indexing (Speeding up data retrieval)
3. CASE Statement (Conditional logic in SQL)
====================================================================
*/

USE practice;

-- =================================================================
-- 1. VIEWS IN SQL
-- =================================================================
/*
- A View is a virtual table based on the result-set of an SQL statement.
- It contains rows and columns just like a real table, pulled from one 
  or more real tables in the database.
- CRUD Operations (Create, Read, Update, Delete) can be performed on 
  simple views.
*/

-- Clean up existing views before creating
DROP VIEW IF EXISTS view2;
DROP VIEW IF EXISTS view3;

-- CREATE VIEW (All students)
CREATE VIEW view2 AS
SELECT * FROM student;

-- READ VIEW
SELECT * FROM view2;

-- CREATE VIEW with condition (Only students with even IDs)
CREATE VIEW view3 AS
SELECT * FROM student 
WHERE (id % 2) = 0;

SELECT * FROM view3;

-- UPDATE DATA THROUGH A VIEW (Updates underlying real table)
UPDATE view3 
SET name = 'Preety Verma' 
WHERE id = 2;

-- MODIFY VIEW DEFINITION (CREATE OR REPLACE)
CREATE OR REPLACE VIEW view3 AS
SELECT * FROM student 
WHERE (id % 2) <> 0;

SELECT * FROM view3;

-- DROP VIEW
DROP VIEW IF EXISTS view2;

-- =================================================================
-- 2. INDEXING IN SQL
-- =================================================================
/*
- Indexes are specialized lookup tables used by the database search 
  engine to speed up data retrieval (similar to a book's index).
- Note: Indexes speed up SELECT queries, but slightly slow down 
  INSERT/UPDATE/DELETE operations.
*/

-- CREATE INDEX (Composite index on multiple columns; can also be single column)
CREATE INDEX index21 ON student(id, name);

-- VIEW EXISTING INDEXES ON A TABLE
SHOW INDEX FROM student;

-- DROP INDEX
DROP INDEX index21 ON student;

-- =================================================================
-- 3. CASE STATEMENT IN SQL
-- =================================================================
/*
- The CASE statement goes through conditions and returns a value 
  when the first condition is met (like an IF-THEN-ELSE statement).

Sample Table: Product
+------------+------+--------+

| Product_id | Name | Rating |
+------------+------+--------+

| 1          | P1   | 5      |
| 2          | P2   | 4      |
| 3          | P3   | 8      |
+------------+------+--------+

Question: Write a query to assign feedback to each product:
- Rating > 5  -> 'Good'
- Rating < 5  -> 'Bad'
- Rating = 5  -> 'Average'
*/

DROP TABLE IF EXISTS Product;
CREATE TABLE Product (
    Product_id INT PRIMARY KEY,
    Name VARCHAR(10),
    Rating INT
);

INSERT INTO Product VALUES 
    (1, 'P1', 5), 
    (2, 'P2', 4), 
    (3, 'P3', 8);

SELECT * FROM Product;

-- ANSWER:
SELECT 
    Product_id, 
    Name, 
    Rating, 
    CASE
        WHEN Rating > 5 THEN 'Good'
        WHEN Rating < 5 THEN 'Bad'
        ELSE 'Average'
    END AS FEEDBACK
FROM Product;
