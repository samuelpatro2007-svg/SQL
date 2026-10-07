select * 
from _10_set_operators.employees_2025;


select *
from _10_set_operators.employees_2025
order by salary;

select *
from _10_set_operators.employees_2025
order by salary desc;


select *
from _10_set_operators.hr_employees;


select 'empployees_2025' as table_name,
count(*) as row_count
from _10_set_operators.employees_2025;


-- null values
select *
from _10_set_operators.hr_employees
where email is null;


select *
from _10_set_operators.it_employees
where city is null;

-- task : i need all tables names and row counts



select *
from _10_set_operators.it_employees
where department = 'it';



select *
from _10_set_operators.employees_2026
order by employee_id;
