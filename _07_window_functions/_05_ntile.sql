-- divide employees into 2 groups (temporarily based on salary)
select  employee_name,
		salary,
		ntile(2) over(order by salary desc)
from _07_window_functions.employees;


-- 4 groups (quartiles)
select  employee_name,
		salary,
		ntile(4) over(order by salary desc)
from _07_window_functions.employees;


-- 5 groups (Quintiles)
select  employee_name,
		salary,
		ntile(5) over(order by salary desc)
from _07_window_functions.employees;

-- 10 groups  (deciles)
select  employee_name,
		salary,
		ntile(10) over(order by salary desc)
from _07_window_functions.employees;


