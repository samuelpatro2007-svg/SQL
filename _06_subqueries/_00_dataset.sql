-- CREATE SCHEMA

CREATE SCHEMA IF NOT EXISTS _06_subqueries;



-- DROP TABLES

DROP TABLE IF EXISTS _06_subqueries.projects;
DROP TABLE IF EXISTS _06_subqueries.employees;
DROP TABLE IF EXISTS _06_subqueries.departments;



-- CREATE DEPARTMENTS TABLE

CREATE TABLE _06_subqueries.departments
(
    department_id   INT PRIMARY KEY,
    department_name VARCHAR(50),
    location        VARCHAR(50)
);



-- CREATE EMPLOYEES TABLE

CREATE TABLE _06_subqueries.employees
(
    employee_id     INT PRIMARY KEY,
    first_name      VARCHAR(50),
    last_name       VARCHAR(50),
    email           VARCHAR(100),
    salary          NUMERIC(10,2),
    hire_date       DATE,
    department_id   INT REFERENCES _06_subqueries.departments(department_id),
    manager_id      INT
);



-- CREATE PROJECTS TABLE

CREATE TABLE _06_subqueries.projects
(
    project_id      INT PRIMARY KEY,
    project_name    VARCHAR(100),
    budget          NUMERIC(12,2),
    employee_id     INT REFERENCES _06_subqueries.employees(employee_id)
);



-- INSERT DEPARTMENTS

INSERT INTO _06_subqueries.departments VALUES
(101,'HR','Hyderabad'),
(102,'Finance','Bangalore'),
(103,'IT','Hyderabad'),
(104,'Sales','Chennai'),
(105,'Marketing','Mumbai'),
(106,'Administration','Delhi');



-- INSERT EMPLOYEES

INSERT INTO _06_subqueries.employees VALUES
(1,'Rahul','Sharma','rahul@company.com',55000,'2020-01-15',103,5),
(2,'Priya','Reddy','priya@company.com',62000,'2019-05-20',102,5),
(3,'Amit','Verma','amit@company.com',70000,'2018-03-18',103,1),
(4,'Sneha','Patel','sneha@company.com',48000,'2022-08-10',101,1),
(5,'Vikram','Singh','vikram@company.com',90000,'2016-11-01',103,NULL),
(6,'Arjun','Kumar','arjun@company.com',58000,'2021-06-12',104,3),
(7,'Pooja','Nair','pooja@company.com',51000,'2023-02-15',105,2),
(8,'Kiran','Rao','kiran@company.com',65000,'2019-10-05',NULL,5),
(9,'Neha','Joshi','neha@company.com',72000,'2017-12-11',102,2),
(10,'Rohit','Mehta','rohit@company.com',45000,'2024-01-01',NULL,3);



-- INSERT PROJECTS

INSERT INTO _06_subqueries.projects VALUES
(1001,'ERP System',800000,1),
(1002,'Banking App',1200000,3),
(1003,'Payroll System',450000,2),
(1004,'CRM Portal',950000,5),
(1005,'Inventory',500000,6),
(1006,'Marketing Dashboard',300000,7),
(1007,'Sales Analytics',700000,9),
(1008,'AI Chatbot',1500000,3),
(1009,'Website Redesign',250000,NULL);