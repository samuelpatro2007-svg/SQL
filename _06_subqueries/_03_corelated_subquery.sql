-- emp salary with more then department average salary
select  e.employee_id,
		e.first_name,
		e.salary,
		e.department_id
from _06_subqueries.employees e 
where e.salary > (
	select avg(e2.salary)
	from _06_subqueries.employees e2 
	where e.department_id = e2.department_id 
);


-- i need highest paid employee in each department
select  e.employee_id,
		e.first_name,
		e.salary,
		e.department_id
from _06_subqueries.employees e
where e.salary = (
	select max(e2.salary)
	from _06_subqueries.employees e2 
	where e.department_id = e2.department_id 
);


-- emp earning above the rahul salary in same department
select  employee_id,
		first_name,
		salary
from _06_subqueries.employees
where department_id = (
	select department_id 
	from _06_subqueries.employees
	where first_name ilike 'rahul'
)
and salary > (
	select salary 
	from _06_subqueries.employees
	where first_name ilike 'rahul'
);


-- alternate
select  e.employee_id,
		e.first_name,
		e.salary,
		e.department_id
from _06_subqueries.employees e
where e.salary > (
	select e2.salary
	from _06_subqueries.employees e2
	where e2.first_name ilike 'rahul' and e.department_id = e2.department_id 
);



-- emp earning above the rahul salary in each department
select   employee_id,
		 first_name,
		 salary,
	     department_id
from _06_subqueries.employees e
where salary > (
	select salary
	from _06_subqueries.employees
	where first_name ilike 'rahul'
);




