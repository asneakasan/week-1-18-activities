
-- phpMyAdmin SQL Dump
-- Week 10 - Library Database
-- Database: wst_lib

CREATE DATABASE IF NOT EXISTS wst_lib;
USE wst_lib;

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";

-- Remove existing tables
DROP TABLE IF EXISTS loans;
DROP TABLE IF EXISTS members;

-- Create members table
CREATE TABLE members (
    id INT(10) UNSIGNED NOT NULL AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Insert members
INSERT INTO members (id, name) VALUES
(1, 'ASNEA'),
(2, 'Student 2');

-- Create loans table
CREATE TABLE loans (
    id INT(10) UNSIGNED NOT NULL AUTO_INCREMENT,
    member_id INT(10) UNSIGNED NOT NULL,
    book_title VARCHAR(150) NOT NULL,
    due_date DATE NOT NULL,
    PRIMARY KEY (id),
    KEY member_id (member_id),
    CONSTRAINT loans_ibfk_1
        FOREIGN KEY (member_id)
        REFERENCES members (id)
        ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Insert loan records
INSERT INTO loans (id, member_id, book_title, due_date) VALUES
(1, 1, 'Clean Code', '2026-12-10'),
(2, 1, 'The Pragmatic Programmer', '2026-12-20'),
(6, 2, 'Database Design', '2026-12-15');

-- Display all members
SELECT * FROM members;

-- Display all loans
SELECT * FROM loans;

-- Display loans with member names
SELECT
    m.name,
    l.book_title,
    l.due_date
FROM loans l
JOIN members m ON m.id = l.member_id
WHERE l.due_date >= '2026-01-01'
ORDER BY m.name, l.due_date;
