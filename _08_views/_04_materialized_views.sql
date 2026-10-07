-- Normal view

create view _08_views.employees_view as
select  employee_name,
		salary,
		experience
from _08_views.employees;

select  *
from _08_views.employee_view;


-- Materilized view
create materialized view _08_views.employees_view_mv as
select  employee_name,
		salary,
		experience
from _08_views.employees;


select  *
from _08_views.employees_view_mv;

