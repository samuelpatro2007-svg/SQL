select  e.first_name,
		d.department_name
from _05_joins.employees e 
right join _05_joins.departments d
on e.department_id = d.department_id;


select  e.first_name,
	 	e.salary,
	 	d.department_name
from _05_joins.employees e 
right join _05_joins.departments d
on e.department_id = d.department_id;


-- display the department with no employees
select  d.department_id,
		d.department_name
from _05_joins.employees e 
right join _05_joins.departments d
on e.department_id = d.department_id
where e.employee_id is null;

--     + 

-- count employees in each department  (Hint : each --> group by)
select  d.department_name,
		count(e.employee_id) as "Employee count"
from _05_joins.employees e 
right join _05_joins.departments d
on e.department_id = d.department_id
group by d.department_name
order by "Employee count" DESC;


select  d.department_name,
		count(e.employee_id) as "Employee count"
from _05_joins.employees e 
right join _05_joins.departments d
on e.department_id = d.department_id
group by d.department_name
order by e.employee_id;


select  d.department_name,
		count(e.employee_id) as "Employee count",
		min(e.employee_id) as "id"
from _05_joins.employees e 
right join _05_joins.departments d
on e.department_id = d.department_id
group by d.department_name
order by "id";




