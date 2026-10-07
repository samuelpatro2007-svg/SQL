CREATE SCHEMA IF NOT EXISTS _12_DML;


-- ============================================================
-- DROP OLD TABLES
-- ============================================================

DROP TABLE IF EXISTS _12_DML.employees;

DROP TABLE IF EXISTS _12_DML.departments;


-- ============================================================
-- CREATE DEPARTMENTS TABLE
-- ============================================================

CREATE TABLE _12_DML.departments
(
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50),
    location VARCHAR(50)
);


-- ============================================================
-- CREATE EMPLOYEES TABLE
-- ============================================================

CREATE TABLE _12_DML.employees
(
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    salary NUMERIC(10,2),
    department_id INT,
    job_title VARCHAR(50),
    hire_date DATE
);


-- ============================================================
-- INSERT DEPARTMENTS
-- ============================================================

INSERT INTO _12_DML.departments
VALUES
(101, 'Human Resources', 'Hyderabad'),
(102, 'Finance', 'Mumbai'),
(103, 'IT', 'Bengaluru'),
(104, 'Sales', 'Chennai'),
(105, 'Marketing', 'Delhi'),
(106, 'Research', 'Pune');


-- ============================================================
-- INSERT EMPLOYEES
-- ============================================================

INSERT INTO _12_DML.employees
VALUES
(1, 'Rahul', 65000.00, 103, 'Software Engineer', '2022-06-15'),
(2, 'Priya', 58000.50, 102, 'Financial Analyst', '2023-01-20'),
(3, 'Amit', 72000.00, 103, 'Backend Developer', '2021-09-10'),
(4, 'Sneha', 54000.00, 104, 'Sales Executive', '2024-02-12'),
(5, 'Vikram', 80000.75, 101, 'HR Manager', '2020-04-25'),
(6, 'Arjun', 60000.00, 103, 'Software Engineer', '2023-07-01'),
(7, 'Pooja', 52000.25, 105, 'Marketing Executive', '2024-05-06'),
(8, 'Kiran', 68000.00, NULL, 'Business Analyst', '2022-11-18'),
(9, 'Neha', 75000.50, 102, 'Finance Manager', '2019-08-14'),
(10, 'Rohit', 49000.00, 104, 'Sales Executive', '2025-01-10');


-- ============================================================
-- VERIFY DATA
-- ============================================================

SELECT *
FROM _12_DML.departments;

SELECT *
FROM _12_DML.employees;

