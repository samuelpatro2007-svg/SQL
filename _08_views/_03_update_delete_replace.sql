-- Can i update the actual table using the view ? Yes

-- (i) Updatable views : -

-- step : 1 : create a simple view
create view _08_views.employee_view as
select  employee_id,
		employee_name,
		salary,
		city
from _08_views.employees;


-- step : 2 : verify the view
select * from _08_views.employee_view;


-- step : 3 : update the salary column in original table without touching the original table
update _08_views.employee_view
set salary = 65500
where employee_id = 15;

-- step : 4 : verify the original table 
select *
from _08_views.employees;


-- A view is updatable, when it uses only 1 table. without any (group by, aggregate function, set operations, etc)


-- (ii) Read only views : -

-- step : 1  : Creation
create view _08_views.join_view as
select  e.employee_name,
		d.department_name,
		e.salary
from _08_views.employees e
join _08_views.departments d
on e.department_id = d.department_id;


-- step : 2 : verification
select *
from _08_views.join_view;


-- step : 3 : updation (error)
update _08_views.join_view
set salary = 85000
where employee_name ilike 'Amit';



-- DELETION
delete from _08_views.employee_view
where employee_id = 15;

select *
from  _08_views.employees;


-- 
create view _08_views.employee_details as
select  employee_id,
		employee_name,
		salary
from _08_views.employees;


select *
from _08_views.employee_details;

create or replace  view _08_views.employee_details as
select  employee_id,
		employee_name,
		salary,
		city
from _08_views.employees;


select *
from _08_views.employee_details;

