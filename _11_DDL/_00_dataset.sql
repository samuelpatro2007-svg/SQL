CREATE SCHEMA IF NOT EXISTS _11_DDL;


-- ============================================================
-- DROP OLD TABLES
-- ============================================================

DROP TABLE IF EXISTS _11_DDL.projects;

DROP TABLE IF EXISTS _11_DDL.employees;

DROP TABLE IF EXISTS _11_DDL.departments;

DROP TABLE IF EXISTS _11_DDL.company_assets;


-- ============================================================
-- CREATE DEPARTMENTS TABLE
-- ============================================================

CREATE TABLE _11_DDL.departments
(
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50),
    location VARCHAR(50),
    budget NUMERIC(12,2)
);


-- ============================================================
-- CREATE EMPLOYEES TABLE
-- ============================================================

CREATE TABLE _11_DDL.employees
(
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    salary NUMERIC(10,2),
    department_id INT,
    email VARCHAR(100),
    hire_date DATE
);


-- ============================================================
-- CREATE PROJECTS TABLE
-- ============================================================

CREATE TABLE _11_DDL.projects
(
    project_id INT PRIMARY KEY,
    project_name VARCHAR(100),
    employee_id INT,
    project_budget NUMERIC(12,2)
);


-- ============================================================
-- CREATE COMPANY_ASSETS TABLE
-- ============================================================

CREATE TABLE _11_DDL.company_assets
(
    asset_id INT PRIMARY KEY,
    asset_name VARCHAR(100),
    asset_type VARCHAR(50),
    employee_id INT
);


-- ============================================================
-- INSERT DEPARTMENTS
-- ============================================================

INSERT INTO _11_DDL.departments
VALUES

(101, 'Human Resources', 'Hyderabad', 850000.00),

(102, 'Finance', 'Mumbai', 1200000.50),

(103, 'IT', 'Bengaluru', 2500000.00),

(104, 'Sales', 'Chennai', 1750000.75),

(105, 'Marketing', 'Delhi', 1500000.00),

(106, 'Administration', 'Pune', 950000.25),

(107, 'Research', NULL, NULL);


-- ============================================================
-- INSERT EMPLOYEES
-- ============================================================

INSERT INTO _11_DDL.employees
VALUES

(1, 'Rahul', 'Sharma', 65000.00, 103,
    'rahul@ica.com', '2022-06-15'),

(2, 'Priya', 'Reddy', 58000.50, 102,
    'priya@ica.com', '2023-01-20'),

(3, 'Amit', 'Kumar', 72000.00, 103,
    'amit@ica.com', '2021-09-10'),

(4, 'Sneha', 'Patel', 54000.00, 104,
    'sneha@ica.com', '2024-02-12'),

(5, 'Vikram', 'Singh', 80000.75, 101,
    'vikram@ica.com', '2020-04-25'),

(6, 'Arjun', 'Rao', 60000.00, 103,
    'arjun@ica.com', '2023-07-01'),

(7, 'Pooja', 'Das', 52000.25, 105,
    'pooja@ica.com', '2024-05-06'),

(8, 'Kiran', NULL, 68000.00, NULL,
    'kiran@ica.com', '2022-11-18'),

(9, 'Neha', 'Verma', 75000.50, 102,
    NULL, '2019-08-14'),

(10, 'Rohit', 'Nair', 49000.00, 107,
    'rohit@ica.com', NULL);


-- ============================================================
-- INSERT PROJECTS
-- ============================================================

INSERT INTO _11_DDL.projects
VALUES

(1001, 'Payroll System', 1, 250000.00),

(1002, 'Inventory Dashboard', 3, 450000.50),

(1003, 'CRM Development', 3, 600000.00),

(1004, 'Sales Portal', 4, 300000.00),

(1005, 'HR Automation', 5, 275000.75),

(1006, 'Finance Analytics', 2, 375000.00),

(1007, 'Mobile Application', 6, 800000.00),

(1008, 'Marketing Campaign', 7, 225000.25),

(1009, 'AI Chatbot', 11, 500000.00),

(1010, 'Research Platform', NULL, NULL);


-- ============================================================
-- INSERT COMPANY ASSETS
-- ============================================================

INSERT INTO _11_DDL.company_assets
VALUES

(501, 'MacBook Pro', 'Laptop', 1),

(502, 'Dell Monitor', 'Monitor', 2),

(503, 'HP Laptop', 'Laptop', 3),

(504, 'iPhone 15', 'Mobile', 4),

(505, 'ThinkPad', 'Laptop', 5),

(506, 'Samsung Monitor', 'Monitor', NULL),

(507, 'iPad Air', 'Tablet', 7),

(508, 'MacBook Air', 'Laptop', 8);


-- ============================================================
-- VERIFY TABLES
-- ============================================================

SELECT * FROM _11_DDL.departments;

SELECT * FROM _11_DDL.employees;

SELECT * FROM _11_DDL.projects;

SELECT * FROM _11_DDL.company_assets;