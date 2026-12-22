# SQL Developer Learning Journey — TechNova

A 14-day hands-on MySQL learning project designed to develop SQL skills from beginner to advanced level.

This project uses **TechNova**, a fictional company, to simulate real company database operations.

## Technologies Used

![MySQL](https://img.shields.io/badge/MySQL-4479A1?logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/Language-SQL-blue)
![Status](https://img.shields.io/badge/Status-In%20Progress-orange)

- MySQL Server
- MySQL Workbench
- GitHub
- VS Code

## About TechNova

TechNova is a fictional company used throughout this SQL learning project.

The database represents common company operations, including employee management, departments, projects, and business reporting.

### Company Departments

- IT
- Sales
- Finance
- Purchase

### Database Tables

| Table | Purpose |
|-------|---------|
| `department` | Stores department information |
| `employee` | Stores employee details and salaries |
| `project` | Stores company project details |
| `department_day2` | Practices department constraints |
| `employee_day2` | Practices DML and table relationships |

## Learning Objectives

- Create and manage MySQL databases
- Understand SQL data types
- Insert, update, and delete records
- Apply database constraints
- Retrieve and filter company data
- Write joins and subqueries
- Create views and stored procedures
- Understand window functions
- Optimize SQL queries
- Complete a company database project

## 14-Day SQL Roadmap

| Day | Topics | Status |
|-----|--------|--------|
| 01 | Database, Tables, Data Types, DDL | ✅ Completed |
| 02 | DML, Constraints, ALTER TABLE | ✅ Completed |
| 03 | SELECT, WHERE, ORDER BY | ⏳ Upcoming |
| 04 | GROUP BY, HAVING, Aggregate Functions | ⏳ Upcoming |
| 05 | String and Mathematical Functions | ⏳ Upcoming |
| 06 | Date Functions, CASE, NULL | ⏳ Upcoming |
| 07 | JOIN and UNION | ⏳ Upcoming |
| 08 | Keys and Database Normalization | ⏳ Upcoming |
| 09 | Subqueries, CTEs, Views | ⏳ Upcoming |
| 10 | Window Functions | ⏳ Upcoming |
| 11 | Indexes and Query Optimization | ⏳ Upcoming |
| 12 | Procedures, Functions, Triggers | ⏳ Upcoming |
| 13 | Transactions, Backup and Import | ⏳ Upcoming |
| 14 | Final Project and Interview Practice | ⏳ Upcoming |

## Repository Structure

```text
sql-learning/
├── README.md
├── Day-01/
│   └── day01_database_tables.sql
├── Day-02/
│   └── day02_dml_constraints_alter.sql
├── Notes/
│   └── sql_concepts.md
└── Final-Project/
    └── technova_company.sql
```

## Daily Study Schedule

| Activity | Duration |
|----------|----------|
| Understand concepts | 30 minutes |
| Write SQL queries | 60 minutes |
| Practice tasks | 30 minutes |
| **Total** | **2 hours** |

## Day 1 — Database Fundamentals

### Topics Covered

- CREATE DATABASE
- USE
- CREATE TABLE
- SHOW TABLES
- DESC
- INSERT
- SELECT
- TRUNCATE
- DROP
- COUNT

### Company Practice

Created the TechNova database and practiced creating department, employee, and project tables.

## Day 2 — DML and Constraints

### Topics Covered

- INSERT
- UPDATE
- DELETE
- PRIMARY KEY
- FOREIGN KEY
- AUTO_INCREMENT
- NOT NULL
- UNIQUE
- DEFAULT
- CHECK
- ALTER TABLE
- ADD COLUMN
- MODIFY COLUMN
- RENAME COLUMN
- DROP COLUMN

### Company Practice

- Added new employees
- Updated employee salaries
- Deleted employee records
- Connected employees with departments
- Added experience and city columns
- Tested database constraints

## How to Run

1. Install MySQL Server and MySQL Workbench.
2. Open MySQL Workbench.
3. Connect to your local MySQL server.
4. Open the SQL file for the day.
5. Execute the script.
6. Review the results.

**Note** — The practice scripts reset their respective practice tables when executed.

## Progress Tracker

- [x] Day 01 — Database Fundamentals
- [x] Day 02 — DML and Constraints
- [ ] Day 03 — Filtering and Sorting
- [ ] Day 04 — Aggregate Functions
- [ ] Day 05 — String and Math Functions
- [ ] Day 06 — Date Functions
- [ ] Day 07 — Joins
- [ ] Day 08 — Normalization
- [ ] Day 09 — Subqueries and CTEs
- [ ] Day 10 — Window Functions
- [ ] Day 11 — Indexes
- [ ] Day 12 — Stored Procedures
- [ ] Day 13 — Transactions
- [ ] Day 14 — Final Project

## Project Goal

My goal is to become a skilled SQL Developer by practicing SQL commands, solving company-based problems, and building a complete MySQL database project.
