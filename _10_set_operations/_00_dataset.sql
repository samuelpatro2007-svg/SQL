-- ============================================================
-- 1. CREATE SCHEMA
-- ============================================================

CREATE SCHEMA IF NOT EXISTS _10_set_operators;


-- ============================================================
-- 2. CLEAN OLD TABLES
-- ============================================================

DROP TABLE IF EXISTS
_10_set_operators.employees_2025;

DROP TABLE IF EXISTS
_10_set_operators.employees_2026;

DROP TABLE IF EXISTS
_10_set_operators.it_employees;

DROP TABLE IF EXISTS
_10_set_operators.hr_employees;

DROP TABLE IF EXISTS
_10_set_operators.sales_employees;


-- ============================================================
-- 3. EMPLOYEES_2025
--
-- Employees who were present in the 2025 system.
--
-- employee_id:
-- 1, 2, 3, 4, 5, 6
-- ============================================================

CREATE TABLE _10_set_operators.employees_2025
(
    employee_id INT,

    employee_name VARCHAR(100),

    department VARCHAR(50),

    city VARCHAR(50),

    salary NUMERIC(10,2),

    email VARCHAR(150),

    joining_date DATE  
);


INSERT INTO _10_set_operators.employees_2025
(
    employee_id,
    employee_name,
    department,
    city,
    salary,
    email,
    joining_date
)

VALUES

(1, 'Arun', 'IT', 'Bangalore', 85000.00,
 'arun@company.com', '2021-06-10'),

(2, 'Bala', 'HR', 'Hyderabad', 60000.00,
 'bala@company.com', '2022-03-15'),

(3, 'Charan', 'Finance', 'Chennai', 75000.00,
 'charan@company.com', '2019-01-20'),

(4, 'Divya', 'IT', 'Bangalore', 95000.00,
 'divya@company.com', '2018-11-05'),

(5, 'Eswar', 'Sales', 'Mumbai', 55000.00,
 'eswar@company.com', '2023-02-10'),

(6, 'Farhan', 'IT', 'Hyderabad', 110000.00,
 'farhan@company.com', '2016-07-25');


-- ============================================================
-- 4. EMPLOYEES_2026
--
-- Some employees continue from 2025.
-- Some are new.
-- Some values intentionally differ.  -- salary hikes, working hours, responsibilities
--
-- Existing:
-- 2, 3, 4, 6      left : 1,5
--
-- New:
-- 7, 8, 9
-- ============================================================

CREATE TABLE _10_set_operators.employees_2026
(
    employee_id INT,

    employee_name VARCHAR(100),

    department VARCHAR(50),

    city VARCHAR(50),

    salary NUMERIC(10,2),

    email VARCHAR(150),

    joining_date DATE
);


INSERT INTO _10_set_operators.employees_2026
(
    employee_id,
    employee_name,
    department,
    city,
    salary,
    email,
    joining_date
)

VALUES

(2, 'Bala', 'HR', 'Hyderabad', 65000.00,
 'bala@company.com', '2022-03-15'),

(3, 'Charan', 'Finance', 'Chennai', 80000.00,
 'charan@company.com', '2019-01-20'),

(4, 'Divya', 'IT', 'Bangalore', 105000.00,
 'divya@company.com', '2018-11-05'),

(6, 'Farhan', 'IT', 'Hyderabad', 120000.00,
 'farhan@company.com', '2016-07-25'),

(7, 'Geetha', 'HR', 'Chennai', 65000.00,
 'geetha@company.com', '2020-09-18'),

(8, 'Hari', 'Finance', 'Bangalore', 90000.00,
 'hari@company.com', '2017-04-12'),

(9, 'Isha', 'Sales', 'Hyderabad', 58000.00,
 'isha@company.com', '2024-01-05');


-- ============================================================
-- 5. IT_EMPLOYEES
--
-- Separate department-based table.
--
-- Notice:
-- Employee 1 and 4 appear here.
-- Employee 6 also appears.
--
-- There is also intentional capitalization variation:
--
-- 'IT'
-- 'it'
--
-- This will become useful later when we discuss
-- how SQL compares values.
-- ============================================================

CREATE TABLE _10_set_operators.it_employees
(
    employee_id INT,

    employee_name VARCHAR(100),

    department VARCHAR(50),

    city VARCHAR(50),

    email VARCHAR(150)
);


INSERT INTO _10_set_operators.it_employees
(
    employee_id,
    employee_name,
    department,
    city,
    email
)

VALUES

(1, 'Arun', 'IT', 'Bangalore',
 'arun@company.com'),

(4, 'Divya', 'IT', 'Bangalore',
 'divya@company.com'),

(6, 'Farhan', 'it', 'Hyderabad',
 'farhan@company.com'),

(10, 'Jaya', 'IT', 'Chennai',
 'jaya@company.com');


-- ============================================================
-- 6. HR_EMPLOYEES
--
-- Separate HR table.
--
-- Some records overlap with other tables.
-- Some are unique.
-- ============================================================

CREATE TABLE _10_set_operators.hr_employees
(
    employee_id INT,

    employee_name VARCHAR(100),

    department VARCHAR(50),

    city VARCHAR(50),

    email VARCHAR(150)
);


INSERT INTO _10_set_operators.hr_employees
(
    employee_id,
    employee_name,
    department,
    city,
    email
)

VALUES

(2, 'Bala', 'HR', 'Hyderabad',
 'bala@company.com'),

(7, 'Geetha', 'HR', 'Chennai',
 'geetha@company.com'),

(11, 'Kavya', 'HR', 'Delhi',
 'kavya@company.com'),

(12, 'Latha', 'hr', 'Mumbai',
 'latha@company.com');


-- ============================================================
-- 7. SALES_EMPLOYEES
--
-- Another separate group.
--
-- Includes overlap and unique records.
-- ============================================================

CREATE TABLE _10_set_operators.sales_employees
(
    employee_id INT,

    employee_name VARCHAR(100),

    department VARCHAR(50),

    city VARCHAR(50),

    email VARCHAR(150)
);


INSERT INTO _10_set_operators.sales_employees
(
    employee_id,
    employee_name,
    department,
    city,
    email
)

VALUES

(5, 'Eswar', 'Sales', 'Mumbai',
 'eswar@company.com'),

(9, 'Isha', 'Sales', 'Hyderabad',
 'isha@company.com'),

(13, 'Manoj', 'Sales', 'Pune',
 'manoj@company.com'),

(14, 'Nisha', 'sales', 'Delhi',
 'nisha@company.com');


-- ============================================================
-- 8. NULL VALUES
--
-- These rows are intentionally included.
--
-- NULL will be useful later when we study
-- set operators and NULL behavior.
-- ============================================================

INSERT INTO _10_set_operators.it_employees
(
    employee_id,
    employee_name,
    department,
    city,
    email
)

VALUES

(15, 'Omkar', 'IT', NULL,     -- city => null
 'omkar@company.com');


INSERT INTO _10_set_operators.hr_employees
(
    employee_id,
    employee_name,
    department,
    city,
    email
)

VALUES

(16, 'Pooja', 'HR', 'Hyderabad',
 NULL);      -- email => email