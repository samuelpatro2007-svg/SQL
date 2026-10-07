
-- 1. first_value
-- display highest paid employee name, along with all employees
select  employee_name,
		salary,
		first_value(salary) over(order by salary desc) as "Highest Paid"
from _07_window_functions.employees;



-- 2. last_value

select  employee_name,
		salary,
		last_value(salary) over(
			order by salary desc
			rows between unbounded preceding
			and unbounded following
		) as "lowest Paid"
from _07_window_functions.employees;
