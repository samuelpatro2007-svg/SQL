select avg(salary)
from _06_subqueries.employees;  -- this is the average salary


-- display all the employees who are earning more than 70,000
select  employee_id,
		first_name,
		salary
from _06_subqueries.employees
where salary > 70000;


-- display all the employees who are earning more than avg salary
select  employee_id,
		first_name,
		salary
from _06_subqueries.employees
where salary < (
	select avg(salary)
	from _06_subqueries.employees
);



-- display employees working in IT department on the basis on department id

-- first we find out the department id and then we give this query to the amin query
select department_id
from _06_subqueries.departments
where department_name ='IT';

select  employee_id,
		first_name,
		department_id 
from _06_subqueries.employees
where department_id = (
	select department_id
	from _06_subqueries.departments
	where department_name ='IT'
);



-- first employee hired in this company
select  employee_id,
		first_name,
		hire_date
from _06_subqueries.employees
where hire_date = (
	select min(hire_date)
	from _06_subqueries.employees
);


-- most recent employee joined in your company
select  employee_id,
		first_name,
		hire_date
from _06_subqueries.employees
where hire_date = (
	select max(hire_date)
	from _06_subqueries.employees
);


-- employees whose salary is more than rahul
select  employee_id,
		first_name
from _06_subqueries.employees
where salary > (
	select salary
	from _06_subqueries.employees
	where first_name like 'Rahul'
);


-- projects having budget more than avg budget

select  project_id,
		project_name,
		budget,
		employee_id
from _06_subqueries.projects
where budget > (
	select avg(budget)
	from _06_subqueries.projects
);


-- i need firstname of employee to the above query also

select  p.project_id,
		p.project_name,
		p.budget,
		e.employee_id,
		e.first_name
from _06_subqueries.projects p
join _06_subqueries.employees e 
on p.employee_id =e.employee_id 
where p.budget > (
	select avg(budget)
	from _06_subqueries.projects
);
























