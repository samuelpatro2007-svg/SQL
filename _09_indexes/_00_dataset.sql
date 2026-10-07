DROP SCHEMA IF EXISTS _09_indexes CASCADE;


CREATE SCHEMA _09_indexes;


CREATE TABLE _09_indexes.employees
(
    employee_id SERIAL PRIMARY KEY,  -- serial --> it creates an auto incrementing column

    employee_name VARCHAR(100),

    department VARCHAR(50),

    city VARCHAR(50),

    salary NUMERIC(10,2),

    experience INT,

    hire_date DATE,

    email VARCHAR(100)
);



-- INSERT 10,000 SAMPLE ROWS


INSERT INTO _09_indexes.employees
(
employee_name,
department,
city,
salary,
experience,
hire_date,
email
)  -- these are the cols that receive values

SELECT

'Employee_' || gs,  -- concatenation

case -- if-else if - else ......ladder
WHEN gs % 5 = 0 THEN 'IT'
WHEN gs % 5 = 1 THEN 'HR'
WHEN gs % 5 = 2 THEN 'Finance'
WHEN gs % 5 = 3 THEN 'Sales'
ELSE 'Marketing'
END,

CASE
WHEN gs % 4 = 0 THEN 'Bangalore'
WHEN gs % 4 = 1 THEN 'Hyderabad'
WHEN gs % 4 = 2 THEN 'Mumbai'
ELSE 'Chennai'
END,


-- :: casting operator here

-- ::  scope resolution operator  (programming languages)

30000 + (random() * 90000)::INT,  -- salary  -min: 30k   max : 1.2 lakh

1 + (random() * 20)::INT,  -- experience

CURRENT_DATE - ((random() * 3000)::INT),  -- every employee will get a different date with in last 3000 days

'employee' || gs || '@ica.com'

FROM generate_series(1,10000) AS gs;  -- generate_series() is a PostgreSQL function.
-- gs represent a number in total series



-- VERIFY DATA


SELECT COUNT(*)

FROM _09_indexes.employees;



SELECT *

FROM _09_indexes.employees

LIMIT 20;



-- CHECK DISTINCT DEPARTMENTS


SELECT DISTINCT department

FROM _09_indexes.employees;



SELECT DISTINCT city

FROM _09_indexes.employees;



SELECT *

FROM _09_indexes.employees

WHERE employee_id=5000;



SELECT *

FROM _09_indexes.employees

WHERE email='employee5000@ica.com';



SELECT *

FROM _09_indexes.employees

WHERE department='IT';



select *
from _09_indexes.employees;
