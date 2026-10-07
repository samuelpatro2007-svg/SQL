-- Intersect :  gives common rows as output

select employee_id
from _10_set_operators.employees_2025
union
select employee_id
from _10_set_operators.employees_2026;


select employee_id
from _10_set_operators.employees_2025
union all
select employee_id
from _10_set_operators.employees_2026;


select employee_id
from _10_set_operators.employees_2025
intersect
select employee_id
from _10_set_operators.employees_2026
order by employee_id;


-- now it is your task to work remaining examples on 'intersect'

