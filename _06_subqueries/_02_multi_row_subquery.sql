-- Employees who are working in hyd
select  employee_id,
		first_name
from _06_subqueries.employees
where department_id IN (
	SELECT department_id
	FROM _06_subqueries.departments
	where location ilike 'hyderabad'
);


-- bangalore or channai
select  employee_id,
		first_name
from _06_subqueries.employees
where department_id IN (
	SELECT department_id
	FROM _06_subqueries.departments
	where location in ('Bangalore', 'Chennai')
);



-- employee who dont work in hyd

select  employee_id,
		first_name
from _06_subqueries.employees
where department_id not IN (
	SELECT department_id
	FROM _06_subqueries.departments
	where location ilike 'hyderabad'
);


-- employees not assigned with any project

select  employee_id,
		first_name
from _06_subqueries.employees
where employee_id not IN (
	SELECT employee_id
	FROM _06_subqueries.projects
	where employee_id is not null
);





