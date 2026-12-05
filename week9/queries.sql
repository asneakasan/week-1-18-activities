
-- WEEK 9 LESSON 2 - queries.sql
-- Database: wst_week9
-- Tables: students, subjects, enrollments

CREATE DATABASE IF NOT EXISTS wst_week9;
USE wst_week9;

-- Remove existing tables before recreating them
DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS subjects;
DROP TABLE IF EXISTS students;

-- Create students table
CREATE TABLE students (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(120) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    year_level TINYINT NOT NULL DEFAULT 1,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- Create subjects table
CREATE TABLE subjects (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    code VARCHAR(10) NOT NULL UNIQUE,
    title VARCHAR(150) NOT NULL,
    units TINYINT NOT NULL DEFAULT 3
) ENGINE=InnoDB;

-- Create enrollments table
CREATE TABLE enrollments (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    student_id INT UNSIGNED NOT NULL,
    subject_id INT UNSIGNED NOT NULL,
    grade DECIMAL(3,2) NULL,
    UNIQUE (student_id, subject_id),
    FOREIGN KEY (student_id) REFERENCES students(id) ON DELETE CASCADE,
    FOREIGN KEY (subject_id) REFERENCES subjects(id) ON DELETE RESTRICT
) ENGINE=InnoDB;

-- Insert 8 students
-- ASNEA and Student 2 to Student 8
-- Student 5 and Student 8 are not enrolled in any subject

INSERT INTO students (full_name, email, year_level) VALUES
    ('ASNEA',       'asnea@example.com',       3),
    ('Student 2',   'student2@example.com',    4),
    ('Student 3',   'student3@example.com',    3),
    ('Student 4',   'student4@example.com',    2),
    ('Student 5',   'student5@example.com',    1),
    ('Student 6',   'student6@example.com',    3),
    ('Student 7',   'student7@example.com',    4),
    ('Student 8',   'student8@example.com',    2);

-- Insert 4 subjects
INSERT INTO subjects (code, title, units) VALUES
    ('IT311', 'Web Systems Technologies', 3),
    ('IT312', 'Information Management', 3),
    ('IT321', 'Systems Integration', 3),
    ('GE101', 'Purposive Communication', 2);

-- Insert 15 enrollments (4 ungraded: grade is NULL)
INSERT INTO enrollments (student_id, subject_id, grade) VALUES
    (1, 1, 1.75), (1, 2, 2.00), (1, 3, NULL),
    (2, 1, 2.25), (2, 2, NULL), (2, 3, 1.75),
    (3, 1, NULL), (3, 2, 1.50), (3, 4, 2.00),
    (4, 1, 3.00), (4, 3, 2.50),
    (6, 1, 1.25), (6, 2, 1.75), (6, 4, NULL),
    (7, 3, 2.00);

-- Check: expect 8 students, 4 subjects, 15 enrollments
SELECT
    (SELECT COUNT(*) FROM students) AS students,
    (SELECT COUNT(*) FROM subjects) AS subjects,
    (SELECT COUNT(*) FROM enrollments) AS enrollments;


-- Query 1: Display all students
-- Expected: ASNEA, Student 2, Student 3, Student 4,
-- Student 5, Student 6, Student 7, Student 8
SELECT id, full_name, year_level
FROM students
ORDER BY full_name;


-- Query 2: Display students in year levels 3 and 4
SELECT full_name, year_level
FROM students
WHERE year_level IN (3, 4)
ORDER BY year_level DESC, full_name ASC;


-- Query 3: Display IT subjects
-- Expected: IT311, IT312, IT321
SELECT code, title, units
FROM subjects
WHERE code LIKE 'IT3%';


-- Query 4: Display enrollments without grades
-- Expected enrollment IDs: 3, 5, 7, 14
SELECT id, student_id, subject_id
FROM enrollments
WHERE grade IS NULL;


-- Query 5: Display five students using LIMIT and OFFSET
SELECT full_name
FROM students
ORDER BY full_name
LIMIT 5 OFFSET 3;


-- Query 6: Display student names, subject codes, and grades
SELECT
    s.full_name,
    sub.code,
    e.grade
FROM enrollments e
JOIN students s ON s.id = e.student_id
JOIN subjects sub ON sub.id = e.subject_id
ORDER BY s.full_name, sub.code;


-- Query 7: Find students who are not enrolled in any subject
-- Expected: Student 5 and Student 8
SELECT s.full_name
FROM students s
LEFT JOIN enrollments e ON e.student_id = s.id
WHERE e.id IS NULL
ORDER BY s.full_name;


-- Query 8: Count enrolled and graded students per subject
SELECT
    sub.code,
    COUNT(*) AS enrolled,
    COUNT(e.grade) AS graded,
    ROUND(AVG(e.grade), 2) AS avg_grade
FROM enrollments e
JOIN subjects sub ON sub.id = e.subject_id
GROUP BY sub.code
ORDER BY sub.code;


-- Query 9: Display subjects with more than 3 enrollments
SELECT
    sub.code,
    COUNT(*) AS enrolled
FROM enrollments e
JOIN subjects sub ON sub.id = e.subject_id
GROUP BY sub.code
HAVING COUNT(*) > 3
ORDER BY enrolled DESC, sub.code;


-- CHALLENGE 1: Cartesian Product
-- Expected: 120 rows (8 students x 15 enrollments)
-- Without an ON condition, every student is paired
-- with every enrollment.

SELECT COUNT(*) AS students FROM students;
SELECT COUNT(*) AS enrollments FROM enrollments;

SELECT COUNT(*) AS joined_rows
FROM students
JOIN enrollments;


-- CHALLENGE 2: Incorrect NULL comparison
-- Expected: 0 rows
-- Using = NULL does not correctly find NULL values.

SELECT *
FROM enrollments
WHERE grade = NULL;


-- Correct query: use IS NULL
-- Expected: 4 rows (IDs 3, 5, 7, 14)

SELECT *
FROM enrollments
WHERE grade IS NULL;


-- CHALLENGE 3: Using an alias in WHERE
-- Expected error: Unknown column 'hours' in 'where clause'
-- WHERE is evaluated before the SELECT alias is available.

SELECT
    code,
    units * 3 AS hours
FROM subjects
WHERE hours > 6;


-- FIX A: Repeat the expression in WHERE
-- Expected: IT311 9, IT312 9, IT321 9

SELECT
    code,
    units * 3 AS hours
FROM subjects
WHERE units * 3 > 6;


-- FIX B: Use HAVING with the alias
-- Expected: IT311 9, IT312 9, IT321 9

SELECT
    code,
    units * 3 AS hours
FROM subjects
HAVING hours > 6;


-- CHALLENGE 4: Incorrect GROUP BY
-- This query selects grade without grouping or aggregating it.
-- Results may be arbitrary when ONLY_FULL_GROUP_BY is disabled.
-- With ONLY_FULL_GROUP_BY enabled, this can produce error #1055.

SELECT
    sub.code,
    e.grade,
    COUNT(*) AS enrolled
FROM enrollments e
JOIN subjects sub ON sub.id = e.subject_id
GROUP BY sub.code;


-- CHALLENGE 5: Check query performance before adding an index

EXPLAIN
SELECT *
FROM students
WHERE year_level = 3;


-- Create an index on year_level
CREATE INDEX idx_students_year
ON students(year_level);


-- Check query performance after adding the index
-- MySQL may still choose a full table scan because
-- this practice table contains only 8 rows.

EXPLAIN
SELECT *
FROM students
WHERE year_level = 3;
