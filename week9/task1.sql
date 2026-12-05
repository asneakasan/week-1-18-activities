
-- WEEK 9 LESSON 1
-- Student Organization Database

CREATE DATABASE IF NOT EXISTS wst_week9;
USE wst_week9;

-- Remove existing tables before recreating them
DROP TABLE IF EXISTS org_registrations;
DROP TABLE IF EXISTS org_events;
DROP TABLE IF EXISTS org_students;

-- Create students table
CREATE TABLE org_students (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Create events table
CREATE TABLE org_events (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    event_name VARCHAR(100) NOT NULL,
    event_date DATE NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Create registrations table
CREATE TABLE org_registrations (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    student_id INT UNSIGNED NOT NULL,
    event_id INT UNSIGNED NOT NULL,
    registration_date DATE NOT NULL,
    UNIQUE (student_id, event_id),
    FOREIGN KEY (student_id)
        REFERENCES org_students(id) ON DELETE RESTRICT,
    FOREIGN KEY (event_id)
        REFERENCES org_events(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Insert student records
INSERT INTO org_students (full_name, email) VALUES
    ('ASNEA', 'asneakasan5@gmail.com'),
    ('Student 2', 'student2@example.com'),
    ('Student 3', 'student3@example.com'),
    ('Student 4', 'student4@example.com'),
    ('Student 5', 'student5@example.com'),
    ('Student 6', 'student6@example.com');

-- Insert event records
INSERT INTO org_events (event_name, event_date) VALUES
    ('Sports Fest', '2026-12-15'),
    ('Tech Talk', '2026-12-18');

-- Insert registration records
INSERT INTO org_registrations (student_id, event_id, registration_date) VALUES
    (1, 1, '2026-11-30'),
    (2, 1, '2026-11-30'),
    (1, 2, '2026-12-01'),
    (4, 2, '2026-12-01');

-- Display all records
SELECT * FROM org_students;
SELECT * FROM org_events;
SELECT * FROM org_registrations;
