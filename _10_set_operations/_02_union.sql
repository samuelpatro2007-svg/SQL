select employee_id
from _10_set_operators.employees_2025
union
select employee_id
from _10_set_operators.employees_2026;


select  employee_id,
		employee_name,
		department
from _10_set_operators.employees_2025
union
select  employee_id,
		employee_name,
		department 
from _10_set_operators.employees_2026;


select employee_id
from _10_set_operators.employees_2025
union
select employee_id
from _10_set_operators.employees_2026
order by employee_id;



select  employee_id,
		employee_name
from _10_set_operators.it_employees
union
select  employee_id,
		employee_name
from _10_set_operators.hr_employees
order by employee_id;







select *
from _10_set_operators.employees_2025
union
select *
from _10_set_operators.employees_2026
order by employee_id;



-- 3 table employees union

select  employee_id,
		employee_name
from _10_set_operators.it_employees
union
select  employee_id,
		employee_name
from _10_set_operators.hr_employees
union
select  employee_id,
		employee_name
from _10_set_operators.sales_employees
order by employee_id;