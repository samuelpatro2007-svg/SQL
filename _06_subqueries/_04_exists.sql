-- employees with atleast one project assigned
select	e.employee_id,
		e.first_name
from _06_subqueries.employees e 
where exists (
	select 1
	from _06_subqueries.projects p 
	where e.employee_id = p.employee_id 
);


-- employees with no project
select	e.employee_id,
		e.first_name
from _06_subqueries.employees e 
where not exists (
	select 1  -- this can be anything (you select anything,  you select your name,  select 'vivek')
	from _06_subqueries.projects p 
	where e.employee_id = p.employee_id 
);


-- departments with atleast one employee
select  d.department_name
from _06_subqueries.departments d
where exists (
	select 1
	from _06_subqueries.employees e 
	where e.department_id = d.department_id 
);


-- department without any employees
select  d.department_name
from _06_subqueries.departments d
where not exists (
	select 1
	from _06_subqueries.employees e 
	where e.department_id = d.department_id 
);


