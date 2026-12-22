-- =====================================================
-- Day 2: DML, Constraints and ALTER TABLE
-- Project: TechNova
-- Database: MySQL
-- =====================================================

-- 1. Create and select database

CREATE DATABASE IF NOT EXISTS technova;
USE technova;

SHOW DATABASES;


-- 2. Reset Day 2 practice tables
-- This deletes previous Day 2 practice records.

DROP TABLE IF EXISTS employee_day2;
DROP TABLE IF EXISTS department_day2;


-- 3. Create department table

CREATE TABLE department_day2 (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50) NOT NULL
);


-- 4. Create employee table

CREATE TABLE employee_day2 (
    emp_id INT AUTO_INCREMENT PRIMARY KEY,
    emp_name VARCHAR(50) NOT NULL,
    emp_email VARCHAR(60) NOT NULL UNIQUE,
    salary DECIMAL(10,2) NOT NULL CHECK (salary > 5000),
    dept_id INT NOT NULL,
    join_date DATE,
    is_active BOOLEAN NOT NULL DEFAULT 1,

    FOREIGN KEY (dept_id)
    REFERENCES department_day2(dept_id)
);


-- 5. View table structure

SHOW TABLES;

DESC department_day2;
DESC employee_day2;


-- 6. Insert departments

INSERT INTO department_day2 (dept_id, dept_name)
VALUES
    (1, 'IT'),
    (2, 'SALES'),
    (3, 'FINANCE'),
    (4, 'PURCHASE');

SELECT * FROM department_day2;


-- 7. Insert employees

INSERT INTO employee_day2
    (emp_name, emp_email, salary, dept_id, join_date)
VALUES
    ('Siva', 'siva@technova.com', 25000, 1, '2024-01-10'),
    ('Priya', 'priya@technova.com', 35000, 2, '2024-03-15'),
    ('Arun', 'arun@technova.com', 30000, 1, '2025-02-20'),
    ('Meena', 'meena@technova.com', 40000, 3, '2025-06-01');

SELECT * FROM employee_day2;


-- 8. Display selected columns

SELECT emp_name, salary
FROM employee_day2;


-- 9. Insert one employee

INSERT INTO employee_day2
    (emp_name, emp_email, salary, dept_id, join_date)
VALUES
    ('Karthik', 'karthik@technova.com', 32000, 1, '2026-01-10');


-- 10. Find Siva

SELECT * FROM employee_day2
WHERE emp_email = 'siva@technova.com';


-- 11. Update Siva's salary
-- Siva's ID is 1 after the table is recreated.

UPDATE employee_day2
SET salary = 28000
WHERE emp_id = 1;

SELECT * FROM employee_day2
WHERE emp_id = 1;


-- 12. Find Karthik before deleting

SELECT * FROM employee_day2
WHERE emp_email = 'karthik@technova.com';


-- 13. Delete Karthik
-- Karthik's ID is 5 in this script.

DELETE FROM employee_day2
WHERE emp_id = 5;


-- 14. Add experience column

ALTER TABLE employee_day2
ADD COLUMN experience_years INT;

DESC employee_day2;


-- 15. Update experience

UPDATE employee_day2
SET experience_years = 3
WHERE emp_id = 1;

UPDATE employee_day2
SET experience_years = 2
WHERE emp_id = 3;

SELECT emp_name, experience_years
FROM employee_day2;


-- 16. Add job title column

ALTER TABLE employee_day2
ADD COLUMN job_title VARCHAR(50);


-- 17. Modify column size

ALTER TABLE employee_day2
MODIFY COLUMN job_title VARCHAR(100);


-- 18. Rename column

ALTER TABLE employee_day2
RENAME COLUMN job_title TO role_title;


-- 19. Remove column

ALTER TABLE employee_day2
DROP COLUMN role_title;


-- 20. View final structure

DESC employee_day2;


-- =====================================================
-- DAY 2 PRACTICE TASKS
-- =====================================================

-- Task 1: Insert Ravi

INSERT INTO employee_day2
    (emp_name, emp_email, salary, dept_id, join_date)
VALUES
    ('Ravi', 'ravi@technova.com', 32000, 2, '2026-02-10');


-- Task 2: Find Priya

SELECT * FROM employee_day2
WHERE emp_name = 'Priya';


-- Update Priya's salary

UPDATE employee_day2
SET salary = 38000
WHERE emp_id = 2;


-- Task 3: Find Ravi

SELECT * FROM employee_day2
WHERE emp_email = 'ravi@technova.com';


-- Delete Ravi
-- Ravi's ID is 6 in this script.

DELETE FROM employee_day2
WHERE emp_id = 6;


-- Task 4: Add city column

ALTER TABLE employee_day2
ADD COLUMN city VARCHAR(50);


-- Task 5: Update Siva's city

UPDATE employee_day2
SET city = 'Chennai'
WHERE emp_id = 1;


-- Task 6: CHECK constraint test
-- Salary 4000 should be rejected.
-- Run this statement individually after removing --.

-- INSERT INTO employee_day2 (emp_name, emp_email, salary, dept_id, join_date) VALUES ('Sam', 'sam@technova.com', 4000, 4, '2026-06-10');


-- Task 7: FOREIGN KEY constraint test
-- Department 99 should be rejected.

-- INSERT INTO employee_day2 (emp_name, emp_email, salary, dept_id, join_date) VALUES ('Samual', 'samual@technova.com', 6000, 99, '2022-05-10');


-- Task 8: UNIQUE constraint test
-- Siva's email already exists.

-- INSERT INTO employee_day2 (emp_name, emp_email, salary, dept_id, join_date) VALUES ('Vijay', 'siva@technova.com', 30000, 1, '2026-03-10');


-- Task 9: Display all employees

SELECT * FROM employee_day2;


-- Task 10: Count employees

SELECT COUNT(*) FROM employee_day2;


-- =====================================================
-- ADDITIONAL SIMPLE PRACTICE
-- =====================================================

-- 21. Display employee names and salaries

SELECT emp_name, salary
FROM employee_day2;


-- 22. Find employees earning more than 30000

SELECT * FROM employee_day2
WHERE salary > 30000;


-- 23. Find IT employees

SELECT * FROM employee_day2
WHERE dept_id = 1;


-- 24. Find active employees

SELECT * FROM employee_day2
WHERE is_active = 1;


-- 25. Count departments

SELECT COUNT(*) FROM department_day2;


-- Expected final results
-- Departments = 4
-- Employees = 4
-- Siva salary = 28000
-- Siva experience = 3
-- Siva city = Chennai
-- Priya salary = 38000
-- Arun experience = 2