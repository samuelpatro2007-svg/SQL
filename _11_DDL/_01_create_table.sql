-- CREATE TABLE --> new table
/*
here we specify.,
	1. column names
	2. data type
	3. constraints (optional)

*/

-- 1. create table
create table _11_ddl.test_table (
	student_id  INT,
	student_name VARCHAR(50),
	age INT,
	course VARCHAR(50)
);


-- 2. create table as
create table _11_ddl.high_salary_employees as 
select  employee_id,
		first_name,
		salary
from _11_ddl.employees
where salary >75000;