-- 1. Lag

select  employee_name,
		salary,
		lag(salary) over(order by salary desc) as "previous person salary"
from _07_window_functions.employees;


-- go back two rows
select  employee_name,
		salary,
		lag(salary,2) over(order by salary desc) as "previous person salary"
from _07_window_functions.employees;




-- 2. lead
select  employee_name,
		salary,
		lead(salary) over(order by salary desc) as "next person salary"
from _07_window_functions.employees;


--
select  employee_name,
		salary,
		lead(salary,2) over(order by salary desc) as "next person salary"
from _07_window_functions.employees;

