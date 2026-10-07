/*

Union : combine + duplicate rows will be removed

Union all : combine + keep duplicate rows

*/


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


-- now it is your task to work remaining examples on 'union all'
