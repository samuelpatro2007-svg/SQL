-- rank() : gives equal rank for identical values (ties)  (global ranking with ties)
select  employee_name,
        salary,
        rank() over(order by salary desc) as "Rank"
from _07_window_functions.employees;



-- dept wise ranking with ties
select  employee_name,
		department_id,
        salary,
        rank() over(partition by department_id order by salary desc) as "Rank"
from _07_window_functions.employees;


-- highest paid emp in each department
with new_table as (
		select  employee_name,
				department_id,
				salary,
				rank() over(partition by department_id order by salary desc) as "Dept ranking"
		from _07_window_functions.employees
)
select  employee_name, department_id, salary
from new_table 
where "Dept ranking" = 1;


-- dense_rank()
select  employee_name,
		department_id,
        salary,
        dense_rank() over(order by salary desc) as "Rank"
from _07_window_functions.employees;


















