-- 1. abs() -- returns the absolute(positive) value of a number

select abs(-100);   

select abs(250);

select abs(-9876.54);

select  employee_id,
		salary,
		ABS(salary) as absolute_salary
from _03_single_row_functions.employees;



-- 2. round : rounds the given number to the nearest integer

select round(25.67);
select round(25.47);
select round(25.50);

select round(60500.756);
select round(60500.756,1);  -- rounds the number to one decimal place
select round(60500.756,2);


-- 3. ceil : always rounds to the number upward

select ceil(25.67);
select ceil(25.47);
select ceil(25.50);

select ceil(60500.756);

-- 4. floor : always rounds to the number downward
select floor(25.67);
select floor(25.47);
select floor(25.50);
select floor(60500.756);


-- 5. power 
select power(2,3);

select power(2,3.5);

select power(2.5,3.5);

-- 6. sqrt
select sqrt(25);

select sqrt(0.16);


-- 7. mod
select mod(10,3);  -- result is in integers only


select  employee_id,
		salary
from _03_single_row_functions.employees
where mod(employee_id,2)=0;

-- 8. random : generates a decimal number between 0 and 1
select random();

-- generate the employee details randomly
select *
from _03_single_row_functions.employees
order by random();


select *
from _03_single_row_functions.employees
order by random()
limit 1;

select *
from _03_single_row_functions.employees
order by random()
limit 3;

-- SIGN : 
/*
	1 --> positive numbers
	0 --> Zero
	-1 --> negative numbers
*/
select sign(-101);
select sign(101);
select sign(0);

-- TRUNC : dont go for rounding ( dont go for approximations)

select trunc(25.99);  -- 25
select trunc(25.9876,1);  -- 25.9 : removes decimals after one digit without rounding
select trunc(25.9876,2);  -- 25.98





