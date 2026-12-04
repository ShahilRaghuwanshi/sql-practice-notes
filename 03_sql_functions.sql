/*
====================================================================
FUNCTIONS IN SQL
====================================================================
SQL functions are built-in programs used to perform operations on data.
There are two main types of functions in SQL:
1. Aggregate Functions (Multiple inputs -> Single output)
2. Scalar Functions    (Single input    -> Single output)
====================================================================
*/

-- =================================================================
-- DATABASE & TABLE SETUP
-- =================================================================
CREATE DATABASE IF NOT EXISTS practice;
USE practice;

CREATE TABLE student (
    id INT PRIMARY KEY,
    name VARCHAR(20),
    marks INT,
    age INT
);

INSERT INTO student VALUES 
    (1, 'Harsh', 90, 19), 
    (2, 'Suresh', 50, 20), 
    (3, 'Pratik', 80, 19), 
    (4, 'Dhanraj', 95, 21), 
    (5, 'Ram', 85, 18);


-- =================================================================
-- 1. AGGREGATE FUNCTIONS
-- Input: Multiple rows | Output: Single summary value
-- Functions: AVG(), COUNT(), MAX(), MIN(), SUM()
-- =================================================================

/*
PRACTICE QUESTIONS:
1. Calculate the average marks of students.
2. Count the total number of students in the table.
3. Find the maximum marks obtained by a student.
4. Find the minimum marks obtained by a student.
5. Find the total marks of all students combined.
*/

-- 1. Average marks
SELECT AVG(marks) AS average_marks FROM student;

-- 2. Total number of students
SELECT COUNT(id) AS total_students FROM student;

-- 3. Maximum marks
SELECT MAX(marks) AS highest_marks FROM student;

-- 4. Minimum marks
SELECT MIN(marks) AS lowest_marks FROM student;

-- 5. Total marks
SELECT SUM(marks) AS total_marks FROM student;


-- =================================================================
-- 2. SCALAR FUNCTIONS
-- Input: Single value | Output: Single transformed value
-- =================================================================

-- 1. UCASE(): Converts a string to uppercase
SELECT UCASE('itika') FROM DUAL;                      -- Output: ITIKA

-- 2. LCASE(): Converts a string to lowercase
SELECT LCASE('ITIKA') FROM DUAL;                      -- Output: itika

-- 3. LENGTH(): Returns the length of a string in bytes/characters
SELECT LENGTH('campusmonk') FROM DUAL;                -- Output: 10

-- 4. ROUND(): Rounds a number to a specified number of decimal places
SELECT ROUND(9.98765, 3) FROM DUAL;                   -- Output: 9.988

-- 5. NOW(): Returns the current system date and time
SELECT NOW() FROM DUAL;                               -- Output: YYYY-MM-DD HH:MM:SS

-- 6. SUBSTRING(): Extracts a substring (string, start_position, length)
SELECT SUBSTRING('CAMPUS MONK', 1, 6) FROM DUAL;      -- Output: CAMPUS

-- 7. CONCAT(): Joins two or more strings together
SELECT CONCAT('ITIKA', ' ', 'LAMBA') FROM DUAL;       -- Output: ITIKA LAMBA

-- 8. REPLACE(): Replaces all occurrences of a substring within a string
SELECT REPLACE('ITIKA', 'I', 'T') FROM DUAL;          -- Output: TTTKA

-- 9. TRIM(): Removes leading and trailing characters from a string
SELECT TRIM('A' FROM 'ITIKA') FROM DUAL;              -- Output: ITIK
SELECT TRIM('I' FROM 'ITIKA') FROM DUAL;              -- Output: TIKA

-- 10. DATE_FORMAT(): Formats a date value based on a specified format
SELECT DATE_FORMAT(NOW(), '%Y-%m-%d') FROM DUAL;      -- Output: e.g., 2026-12-04
