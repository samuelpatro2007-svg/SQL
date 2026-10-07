/*
 1. returns every row from both tables
 2. matching rows will be merged, and unmatched will receive a NULL value
 */

select  e.first_name,
		d.department_name,
		e.salary 
from _05_joins.employees e 
full outer join _05_joins.departments d  
on e.department_id = d.department_id;


-- employees without departments and departments without employees (v.imp)

select  e.first_name,
		d.department_name
from _05_joins.departments d 
full outer join _05_joins.employees e 
on e.department_id = d.department_id
where d.department_id is null
or
e.department_id is null;






