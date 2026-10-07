-- disploy employee detials along with dept name

select  e.employee_name,
		e.salary,
		d.department_name
from _08_views.employees e 
join _08_views.departments d 
on e.department_id = d.department_id ;



-- create view for the above table
create view _08_views.empDeptname as
select  e.employee_name,
		e.salary,
		d.department_name
from _08_views.employees e 
join _08_views.departments d 
on e.department_id = d.department_id;


-- IT branch
create view _08_views.IT_employees as
select  e.employee_name,
		e.salary,
		d.department_name
from _08_views.employees e 
join _08_views.departments d 
on e.department_id = d.department_id
where d.department_name ilike 'IT';


select * from _08_views.IT_employees;


-- task : i need remaining branches too




