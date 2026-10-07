-- First Query : display employees who are earning more than atleast any of the IT employee

-- The following 6 queries are steps, to achive the above query

-- 1. first fetch the dept_id of the IT department
select department_id
from _06_subqueries.departments
where department_name ilike 'IT';

-- 2. you select the salaries of that IT guys
select salary
from _06_subqueries.employees
where department_id = 103;


-- 3. alternate to above query (IT guys salaries)
select salary
from _06_subqueries.employees
where department_id = (
	select department_id
	from _06_subqueries.departments
	where department_name ilike 'IT'
);


-- 4. i will take out all the employees salary
select  salary as "Employee salaries"
from _06_subqueries.employees;


-- 5. let us try a random figure
select  salary as "Employee salaries"
from _06_subqueries.employees
where salary > 65000;


-- 6. now you try with that IT guys salaries
select  salary as "Employee salaries"
from _06_subqueries.employees
where salary > any (
	select salary
	from _06_subqueries.employees
	where department_id = (
		select department_id
		from _06_subqueries.departments
		where department_name ilike 'IT'
	)
);


-- Next Query : display employees who are earning more than all of the IT employee
select  salary as "Employee salaries"
from _06_subqueries.employees
where salary > all (
	select salary
	from _06_subqueries.employees
	where department_id = (
		select department_id
		from _06_subqueries.departments
		where department_name ilike 'IT'
	)
);  -- returns nothing

