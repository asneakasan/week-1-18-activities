
-- phpMyAdmin SQL Dump
-- Week 9 Database: wst_week9

CREATE DATABASE IF NOT EXISTS wst_week9;
USE wst_week9;

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";

-- Drop existing tables in the correct order
DROP TABLE IF EXISTS org_registrations;
DROP TABLE IF EXISTS norm_order_items;
DROP TABLE IF EXISTS norm_customer_phones;
DROP TABLE IF EXISTS norm_orders;
DROP TABLE IF EXISTS norm_products;
DROP TABLE IF EXISTS norm_suppliers;
DROP TABLE IF EXISTS norm_customers;
DROP TABLE IF EXISTS org_events;
DROP TABLE IF EXISTS org_students;
DROP TABLE IF EXISTS bad_orders;

-- =========================================
-- BAD ORDERS TABLE (UNNORMALIZED DATA)
-- =========================================

CREATE TABLE bad_orders (
    order_id INT(11) DEFAULT NULL,
    customer VARCHAR(100) DEFAULT NULL,
    customer_tel VARCHAR(60) DEFAULT NULL,
    items TEXT DEFAULT NULL,
    supplier VARCHAR(100) DEFAULT NULL,
    supplier_tel VARCHAR(40) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO bad_orders
(order_id, customer, customer_tel, items, supplier, supplier_tel)
VALUES
(1, 'ASNEA', '09000000001, 09000000002', 'Coke x2, Bread x1, Load x1', 'Supplier A', '09000000007'),
(2, 'Student 2', '09000000003', 'Coke x1, Bread x2', 'Supplier A', '09000000007'),
(3, 'Student 3', '09000000004', 'Milk x3', 'Supplier B', '09000000008'),
(4, 'Student 4', '09000000005, 09000000006', 'Bread x1, Milk x2', 'Supplier B', '09000000008');

-- =========================================
-- NORMALIZED TABLES
-- =========================================

CREATE TABLE norm_customers (
    customer_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO norm_customers (customer_id, customer_name) VALUES
(1, 'ASNEA'),
(2, 'Student 2'),
(3, 'Student 3'),
(4, 'Student 4');

-- Customer phone numbers
CREATE TABLE norm_customer_phones (
    phone_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    customer_id INT UNSIGNED NOT NULL,
    phone VARCHAR(20) NOT NULL,
    FOREIGN KEY (customer_id)
        REFERENCES norm_customers(customer_id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO norm_customer_phones (phone_id, customer_id, phone) VALUES
(1, 1, '09000000001'),
(2, 1, '09000000002'),
(3, 2, '09000000003'),
(4, 3, '09000000004'),
(5, 4, '09000000005'),
(6, 4, '09000000006');

-- Suppliers
CREATE TABLE norm_suppliers (
    supplier_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    supplier_name VARCHAR(100) NOT NULL,
    supplier_tel VARCHAR(40) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO norm_suppliers (supplier_id, supplier_name, supplier_tel) VALUES
(1, 'Supplier A', '09000000007'),
(2, 'Supplier B', '09000000008');

-- Orders
CREATE TABLE norm_orders (
    order_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    customer_id INT UNSIGNED NOT NULL,
    supplier_id INT UNSIGNED NOT NULL,
    FOREIGN KEY (customer_id)
        REFERENCES norm_customers(customer_id),
    FOREIGN KEY (supplier_id)
        REFERENCES norm_suppliers(supplier_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO norm_orders (order_id, customer_id, supplier_id) VALUES
(1, 1, 1),
(2, 2, 1),
(3, 3, 2),
(4, 4, 2);

-- Products
CREATE TABLE norm_products (
    product_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO norm_products (product_id, product_name) VALUES
(1, 'Coke'),
(2, 'Bread'),
(3, 'Load'),
(4, 'Milk');

-- Order items
CREATE TABLE norm_order_items (
    order_id INT UNSIGNED NOT NULL,
    product_id INT UNSIGNED NOT NULL,
    quantity INT UNSIGNED NOT NULL,
    PRIMARY KEY (order_id, product_id),
    FOREIGN KEY (order_id)
        REFERENCES norm_orders(order_id) ON DELETE CASCADE,
    FOREIGN KEY (product_id)
        REFERENCES norm_products(product_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO norm_order_items (order_id, product_id, quantity) VALUES
(1, 1, 2),
(1, 2, 1),
(1, 3, 1),
(2, 1, 1),
(2, 2, 2),
(3, 4, 3),
(4, 2, 1),
(4, 4, 2);

-- =========================================
-- WEEK 9 LESSON 1: STUDENT ORGANIZATION
-- =========================================

CREATE TABLE org_students (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO org_students (id, full_name, email) VALUES
(1, 'ASNEA', 'asneakasan5@gmail.com'),
(2, 'Student 2', 'student2@example.com'),
(3, 'Student 3', 'student3@example.com'),
(4, 'Student 4', 'student4@example.com'),
(5, 'Student 5', 'student5@example.com'),
(6, 'Student 6', 'student6@example.com');

-- Events
CREATE TABLE org_events (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    event_name VARCHAR(100) NOT NULL,
    event_date DATE NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO org_events (id, event_name, event_date) VALUES
(1, 'Sports Fest', '2026-12-15'),
(2, 'Tech Talk', '2026-12-18');

-- Registrations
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

INSERT INTO org_registrations
(id, student_id, event_id, registration_date) VALUES
(1, 1, 1, '2026-11-30'),
(2, 2, 1, '2026-11-30'),
(3, 1, 2, '2026-12-01'),
(4, 4, 2, '2026-12-01');

-- =========================================
-- CHECK THE DATA
-- =========================================

SELECT * FROM bad_orders;
SELECT * FROM norm_customers;
SELECT * FROM norm_customer_phones;
SELECT * FROM norm_suppliers;
SELECT * FROM norm_orders;
SELECT * FROM norm_products;
SELECT * FROM norm_order_items;

SELECT * FROM org_students;
SELECT * FROM org_events;
SELECT * FROM org_registrations;

-- Query: total units sold per product
SELECT
    p.product_name,
    SUM(oi.quantity) AS units_sold
FROM norm_order_items oi
JOIN norm_products p ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name
ORDER BY units_sold DESC;
