/*
====================================================================
CONSTRAINTS AND KEYS IN SQL
====================================================================
Keys:
1. PRIMARY KEY
2. FOREIGN KEY

Constraints:
1. UNIQUE
2. CHECK
3. DEFAULT
4. NOT NULL
====================================================================
*/

USE sql_practice;

-- =================================================================
-- 1. KEYS
-- =================================================================

-- -----------------------------------------------------------------
-- 1. PRIMARY KEY: Uniquely identifies each record in a table.
-- Note: A table can have only ONE Primary Key (and it cannot be NULL).

-- 1st Way: Defining Primary Key during table creation
CREATE TABLE student_info (
    id INT PRIMARY KEY,
    name VARCHAR(20),
    course_id INT
);

-- 2nd Way: Adding Primary Key to an already created table using ALTER
CREATE TABLE students_info (
    id INT,
    name VARCHAR(20),
    course_id INT
);

ALTER TABLE students_info 
ADD CONSTRAINT pk_students PRIMARY KEY (id);


-- -----------------------------------------------------------------
-- 2. FOREIGN KEY: Used to link two tables together and maintain referential integrity.

-- Parent Table
CREATE TABLE course (
    course_id INT PRIMARY KEY,
    name VARCHAR(30),
    duration INT
);

INSERT INTO course VALUES 
    (1, 'BTECH CSE', 4),
    (2, 'BTECH IT', 4),
    (3, 'BTECH ECE', 4);

SELECT * FROM course;

-- 1st Way: Defining Foreign Key during table creation (Child Table)
CREATE TABLE student3_info (
    id INT PRIMARY KEY,
    name VARCHAR(30),
    course_id INT,
    FOREIGN KEY (course_id) REFERENCES course(course_id)
);

INSERT INTO student3_info VALUES 
    (1, 'Jonny', 1),
    (2, 'Manny', 3),
    (3, 'Tonny', 2);

SELECT * FROM student3_info;

-- 2nd Way: Adding Foreign Key to an existing table using ALTER
CREATE TABLE student4_info (
    id INT PRIMARY KEY,
    name VARCHAR(30),
    course_id INT
);

ALTER TABLE student4_info 
ADD CONSTRAINT fk_student_course FOREIGN KEY (course_id) REFERENCES course(course_id);

SELECT * FROM student4_info;


-- =================================================================
-- 2. CONSTRAINTS (UNIQUE, CHECK, DEFAULT, NOT NULL)
-- Rules enforced on data columns to ensure data accuracy and reliability.
-- =================================================================

CREATE TABLE students5_info (
    id INT PRIMARY KEY,
    name VARCHAR(20) UNIQUE NOT NULL,    -- Must be unique and cannot be empty
    age INT CHECK (age >= 18),           -- Ensures age is 18 or older
    college_name VARCHAR(20) DEFAULT 'IIT' -- Sets 'IIT' if no value is provided
);

-- Inserting data without specifying 'college_name' to test DEFAULT constraint
INSERT INTO students5_info (id, name, age) VALUES (1, 'Rony', 22);

SELECT * FROM students5_info;
