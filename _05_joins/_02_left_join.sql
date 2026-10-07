select  e.first_name,
		d.department_name
from _05_joins.employees e 
left join _05_joins.departments d
on e.department_id = d.department_id;


select  e.first_name,
	 	e.salary,
	 	d.department_name
from _05_joins.employees e 
left join _05_joins.departments d
on e.department_id = d.department_id;