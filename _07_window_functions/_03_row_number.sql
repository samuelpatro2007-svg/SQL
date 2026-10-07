-- global ranking
select  employee_name,
		salary,
		row_number() over(order by salary desc) as "Global ranking"
from _07_window_functions.employees;


-- department wise ranking
select  employee_name,
		department_id,
		salary,
		row_number() over(partition by department_id order by salary desc) as "Dept ranking"
from _07_window_functions.employees;


-- highest paid employee in each department
with new_table as (
		select  employee_name,
				department_id,
				salary,
				row_number() over(partition by department_id order by salary desc) as "Dept ranking"
		from _07_window_functions.employees
)
select  employee_name, department_id, salary
from new_table 
where "Dept ranking" = 1;



-- top 3 emp in each department
with new_table as (
		select  employee_name,
				department_id,
				salary,
				row_number() over(partition by department_id order by salary desc) as "Dept ranking"
		from _07_window_functions.employees
)
select  employee_name, department_id, salary
from new_table 
where "Dept ranking" = 3;