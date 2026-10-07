

DROP SCHEMA IF EXISTS _08_views CASCADE;

CREATE SCHEMA _08_views;


CREATE TABLE _08_views.departments
(
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(50) NOT NULL,
    location VARCHAR(50)
);



INSERT INTO _08_views.departments
(department_name, location)

VALUES

('IT','Bangalore'),

('HR','Hyderabad'),

('Finance','Mumbai'),

('Sales','Delhi'),

('Marketing','Chennai');




CREATE TABLE _08_views.employees
(
    employee_id SERIAL PRIMARY KEY,

    employee_name VARCHAR(100),

    department_id INT REFERENCES _08_views.departments(department_id),

    salary NUMERIC(10,2),

    experience INT,

    hire_date DATE,

    city VARCHAR(50)
);




INSERT INTO _08_views.employees
(employee_name,
department_id,
salary,
experience,
hire_date,
city)

VALUES

('Amit',1,95000,8,'2018-03-15','Bangalore'),

('Rahul',1,85000,6,'2019-06-20','Bangalore'),

('Kiran',1,76000,4,'2021-02-18','Mysore'),

('Sneha',2,52000,3,'2022-04-10','Hyderabad'),

('Divya',2,61000,5,'2020-07-22','Hyderabad'),

('Priya',3,88000,7,'2019-09-14','Mumbai'),

('Ajay',3,79000,5,'2021-12-01','Pune'),

('Ramesh',4,67000,4,'2021-01-11','Delhi'),

('Nisha',4,71000,5,'2020-08-30','Noida'),

('Pooja',5,73000,6,'2019-11-19','Chennai'),

('Arjun',5,69000,4,'2022-01-05','Coimbatore'),

('Vikram',1,99000,10,'2016-05-16','Bangalore'),

('Meena',2,58000,4,'2021-06-08','Warangal'),

('Suresh',3,91000,9,'2017-10-12','Mumbai'),

('Anita',4,64000,3,'2022-09-18','Delhi');



-- verify

SELECT *
FROM _08_views.departments;

SELECT *
FROM _08_views.employees;
