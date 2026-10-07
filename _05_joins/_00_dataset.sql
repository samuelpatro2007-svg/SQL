CREATE SCHEMA IF NOT EXISTS _05_joins;


DROP TABLE IF EXISTS _05_joins.projects;

DROP TABLE IF EXISTS _05_joins.employees;

DROP TABLE IF EXISTS _05_joins.departments;


CREATE TABLE _05_joins.departments
(
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50),
    location VARCHAR(50)
);


CREATE TABLE _05_joins.employees
(
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    salary NUMERIC(10,2),
    department_id INT
);


CREATE TABLE _05_joins.projects
(
    project_id INT PRIMARY KEY,
    project_name VARCHAR(100),
    employee_id INT
);



-- INSERT DEPARTMENTS

INSERT INTO _05_joins.departments
VALUES

(101,'Human Resources','Hyderabad'),

(102,'Finance','Mumbai'),

(103,'IT','Bengaluru'),

(104,'Sales','Chennai'),

(105,'Marketing','Delhi'),

(106,'Administration','Pune');



-- INSERT EMPLOYEES

INSERT INTO _05_joins.employees
VALUES

(1,'Rahul',65000,103),

(2,'Priya',58000,102),

(3,'Amit',72000,103),

(4,'Sneha',54000,104),

(5,'Vikram',80000,101),

(6,'Arjun',60000,103),

(7,'Pooja',52000,105),

(8,'Kiran',68000,NULL),

(9,'Neha',75000,102),

(10,'Rohit',49000,107);



-- INSERT PROJECTS

INSERT INTO _05_joins.projects
VALUES

(1001,'Payroll System',1),

(1002,'Inventory Dashboard',3),

(1003,'CRM Development',3),

(1004,'Sales Portal',4),

(1005,'HR Automation',5),

(1006,'Finance Analytics',2),

(1007,'Mobile Application',6),

(1008,'Marketing Campaign',7),

(1009,'AI Chatbot',11);
















ALTER TABLE _05_joins.employees
ADD COLUMN manager_id INT;


-- Rahul reports to Vikram
UPDATE _05_joins.employees
SET manager_id = 5
WHERE employee_id = 1;

-- Priya reports to Vikram
UPDATE _05_joins.employees
SET manager_id = 5
WHERE employee_id = 2;

-- Amit reports to Rahul
UPDATE _05_joins.employees
SET manager_id = 1
WHERE employee_id = 3;

-- Sneha reports to Rahul
UPDATE _05_joins.employees
SET manager_id = 1
WHERE employee_id = 4;

-- Vikram is the CEO (no manager)
UPDATE _05_joins.employees
SET manager_id = NULL
WHERE employee_id = 5;

-- Arjun reports to Amit
UPDATE _05_joins.employees
SET manager_id = 3
WHERE employee_id = 6;

-- Pooja reports to Priya
UPDATE _05_joins.employees
SET manager_id = 2
WHERE employee_id = 7;

-- Kiran reports to Vikram
UPDATE _05_joins.employees
SET manager_id = 5
WHERE employee_id = 8;

-- Neha reports to Priya
UPDATE _05_joins.employees
SET manager_id = 2
WHERE employee_id = 9;

-- Rohit reports to Amit
UPDATE _05_joins.employees
SET manager_id = 3
WHERE employee_id = 10;