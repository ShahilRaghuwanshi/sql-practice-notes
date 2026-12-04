/*
====================================================================
TYPES OF COMMANDS IN SQL
====================================================================
There are 5 main types of SQL commands:
1. DDL (Data Definition Language)
2. DML (Data Manipulation Language)
3. DCL (Data Control Language)
4. TCL (Transaction Control Language)
5. DQL (Data Query Language)
====================================================================
*/

-- =================================================================
-- 1. DDL (DATA DEFINITION LANGUAGE)
-- Used to define and modify database structure/schema.
-- Commands: CREATE, ALTER, TRUNCATE, DROP
-- =================================================================

-- 1. CREATE: Create a new database and table
CREATE DATABASE sql_practice;
USE sql_practice;

CREATE TABLE student (
    id INT PRIMARY KEY, 
    name VARCHAR(50),
    course_id INT
);

-- -----------------------------------------------------------------
-- 2. ALTER: Modify the structure of an existing table

-- Add and remove a column
ALTER TABLE student ADD COLUMN marks INT;
ALTER TABLE student DROP COLUMN marks;

-- Add and remove a constraint
ALTER TABLE student ADD CONSTRAINT unique_course UNIQUE (course_id);
ALTER TABLE student DROP INDEX unique_course; -- Note: MySQL syntax (use DROP CONSTRAINT in PostgreSQL/SQL Server)

-- Modify the data type of an existing column
ALTER TABLE student MODIFY COLUMN id VARCHAR(30);
ALTER TABLE student MODIFY COLUMN id INT;

-- Rename an existing column
ALTER TABLE student RENAME COLUMN id TO std_id;
ALTER TABLE student RENAME COLUMN std_id TO id; -- Renamed back to 'id' for subsequent queries

-- Rename the table itself
ALTER TABLE student RENAME TO students;
ALTER TABLE students RENAME TO student;

-- -----------------------------------------------------------------
-- 3. TRUNCATE: Remove all records from a table (keeps structure)
TRUNCATE TABLE student;

-- -----------------------------------------------------------------
-- 4. DROP: Permanently delete a table or database
-- (Commented out so the script can continue running below)
-- DROP TABLE student;
-- DROP DATABASE sql_practice;


-- =================================================================
-- 2. DML (DATA MANIPULATION LANGUAGE)
-- Used to manage data inside schema objects.
-- Commands: INSERT, UPDATE, DELETE
-- =================================================================

-- 1. INSERT: Add new rows of data
INSERT INTO student (id, name, course_id) VALUES (1, 'Jenny', 1);
INSERT INTO student VALUES (2, 'Mennie', 2);

-- Insert multiple rows at once
INSERT INTO student VALUES 
    (3, 'Jony', 3), 
    (4, 'Tony', 4);

-- -----------------------------------------------------------------
-- 2. UPDATE: Modify existing records
UPDATE student 
SET name = 'Polly' 
WHERE id = 1;

-- -----------------------------------------------------------------
-- 3. DELETE: Remove specific records
DELETE FROM student 
WHERE id = 1;


-- =================================================================
-- 3. DCL (DATA CONTROL LANGUAGE)
-- Used to control access and permissions in the database.
-- Commands: GRANT, REVOKE
-- =================================================================

-- 1. GRANT: Give user access privileges
GRANT SELECT, INSERT ON sql_practice.student TO 'username'@'localhost';

-- 2. REVOKE: Take back permissions from a user
REVOKE INSERT ON sql_practice.student FROM 'username'@'localhost';


-- =================================================================
-- 4. TCL (TRANSACTION CONTROL LANGUAGE)
-- Used to manage changes made by DML statements.
-- Commands: COMMIT, ROLLBACK, SAVEPOINT
-- =================================================================

START TRANSACTION;

INSERT INTO student VALUES (5, 'Rony', 5);
SAVEPOINT s1;

INSERT INTO student VALUES (6, 'Mony', 6);
SAVEPOINT s2;

INSERT INTO student VALUES (7, 'Tony', 7);
SAVEPOINT s3;

-- Undo changes back to savepoint s1 (removes Mony and Tony)
ROLLBACK TO s1;

-- Permanently save the transaction (keeps Rony)
COMMIT;


-- =================================================================
-- 5. DQL (DATA QUERY LANGUAGE)
-- Used to fetch data from the database.
-- Commands: SELECT
-- =================================================================

SELECT * FROM student;
