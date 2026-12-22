-- =====================================================
-- Day 1: Database, Tables and Data Types
-- Project: TechNova
-- Database: MySQL
-- =====================================================

-- 1. View available databases
SHOW DATABASES;

-- 2. Create and select the database
CREATE DATABASE IF NOT EXISTS technova;
USE technova;

-- 3. Remove old practice tables before recreating them
-- This allows the script to run multiple times.
DROP TABLE IF EXISTS project;
DROP TABLE IF EXISTS employee;
DROP TABLE IF EXISTS department;

-- 4. Create department table
CREATE TABLE department (
    dept_id INT,
    dept_name VARCHAR(50),
    location VARCHAR(50)
);

-- 5. Create employee table
CREATE TABLE employee (
    emp_id INT,
    emp_name VARCHAR(60),
    emp_email VARCHAR(80),
    salary DECIMAL(10,2),
    join_date DATE,
    is_active BOOLEAN
);

-- 6. View tables and structure
SHOW TABLES;

DESC department;
DESC employee;

-- 7. Insert department records
INSERT INTO department VALUES
    (1, 'IT', 'Chennai'),
    (2, 'SALES', 'Pondicherry'),
    (3, 'PURCHASE', 'Theni'),
    (4, 'FINANCE', 'Coimbatore');

-- 8. Insert employee records
INSERT INTO employee VALUES
    (101, 'Jeon', 'jeon@example.com', 450000.00, '2025-10-06', 1),
    (102, 'Tae', 'tae@example.com', 400000.00, '2025-12-20', 1),
    (103, 'Jimin', 'jimin@example.com', 350000.00, '2024-10-13', 1),
    (104, 'Suga', 'suga@example.com', 300000.00, '2024-04-18', 1),
    (105, 'Jin', 'jin@example.com', 250000.00, '2023-12-04', 1),
    (106, 'Namjoon', 'namjoon@example.com', 200000.00, '2022-09-05', 0);

-- 9. View records
SELECT * FROM department;
SELECT * FROM employee;

-- 10. Practice CREATE TABLE
CREATE TABLE project (
    project_id INT,
    project_name VARCHAR(60),
    start_date DATE,
    budget DECIMAL(10,2)
);

-- 11. Practice TRUNCATE TABLE
TRUNCATE TABLE project;

-- 12. View project table structure
DESC project;

-- 13. Count project records
SELECT COUNT(*) AS total_projects FROM project;

-- 14. Practice DROP TABLE
DROP TABLE project;

-- 15. Task 5: Verify record counts
SELECT COUNT(*) AS total_departments FROM department;
SELECT COUNT(*) AS total_employees FROM employee;

-- Run the entire script twice.
-- Expected department count = 4
-- Expected employee count = 6
-- Expected project count before DROP = 0
