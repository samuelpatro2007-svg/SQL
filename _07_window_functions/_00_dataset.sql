DROP SCHEMA IF EXISTS _07_window_functions CASCADE;

CREATE SCHEMA _07_window_functions;


CREATE TABLE _07_window_functions.departments
(
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50) NOT NULL
);



CREATE TABLE _07_window_functions.employees
(
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50) NOT NULL,
    gender CHAR(1),
    department_id INT,
    salary NUMERIC(10,2),
    hire_date DATE,
    experience INT,
    city VARCHAR(40),

    CONSTRAINT fk_department
    FOREIGN KEY(department_id)
    REFERENCES _07_window_functions.departments(department_id)
);


INSERT INTO _07_window_functions.departments
VALUES
(101,'HR'),
(102,'Finance'),
(103,'IT'),
(104,'Sales'),
(105,'Marketing'),
(106,'Administration');


INSERT INTO _07_window_functions.employees
(employee_id,employee_name,gender,department_id,salary,hire_date,experience,city)
VALUES
(1,'Rahul','M',103,85000,'2018-01-15',8,'Hyderabad'),
(2,'Priya','F',102,73000,'2019-06-20',6,'Bangalore'),
(3,'Amit','M',103,95000,'2016-03-12',10,'Hyderabad'),
(4,'Sneha','F',101,52000,'2022-09-01',3,'Chennai'),
(5,'Vikram','M',104,67000,'2020-11-10',5,'Mumbai'),
(6,'Anjali','F',105,62000,'2021-05-18',4,'Delhi'),
(7,'Kiran','M',103,78000,'2019-12-01',6,'Hyderabad'),
(8,'Pooja','F',102,73000,'2018-08-08',7,'Bangalore'),
(9,'Arjun','M',104,88000,'2017-07-15',9,'Mumbai'),
(10,'Neha','F',106,55000,'2023-02-14',2,'Pune'),
(11,'Suresh','M',101,50000,'2021-01-05',4,'Chennai'),
(12,'Deepa','F',105,64000,'2020-04-28',5,'Delhi'),
(13,'Ramesh','M',103,99000,'2015-09-09',11,'Hyderabad'),
(14,'Kavya','F',104,73000,'2019-03-25',6,'Mumbai'),
(15,'Manoj','M',106,58000,'2022-01-01',3,'Pune'),
(16,'Divya','F',102,81000,'2017-10-10',8,'Bangalore'),
(17,'Harish','M',105,62000,'2020-08-18',5,'Delhi'),
(18,'Swathi','F',101,54000,'2023-04-04',2,'Chennai'),
(19,'Ajay','M',104,95000,'2016-12-12',10,'Mumbai'),
(20,'Nisha','F',103,76000,'2021-06-16',4,'Hyderabad');



SELECT *
FROM _07_window_functions.departments;


SELECT *
FROM _07_window_functions.employees
ORDER BY employee_id;