select  employee_id,
		employee_name,
		salary
from _08_views.employees;


-- for the above query i want to create a small name
create view _08_views.myempview as
select  employee_id,
		employee_name,
		salary
from _08_views.employees;



select * from _08_views.myempview;




-- create a view for emp who earn more than 75,000

-- step 1: write the query first
select  employee_id,
		employee_name,
		salary
from _08_views.employees
where salary > 75000;


-- step 2: create the view
create view _08_views.high_salaries as
select  employee_id,
		employee_name,
		salary
from _08_views.employees
where salary > 75000;


select * from _08_views.high_salaries;



-- working with calculated columns
create view _08_views.calculated_columns as
select  employee_id,
		employee_name,
		salary,
		salary  * 12 as "Annual CTC"
from _08_views.employees;


select  employee_name,
		"Annual CTC"
from _08_views.calculated_columns;


-- task : create another view from calculated columns







