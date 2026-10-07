-- display department wise average salary without collapsing any rows
select  employee_name,
		department_id,
		salary,
		round(avg(salary) over(), 2) as "Avg Salary"
from _07_window_functions.employees;   -- i got same salary for everyone, how to handle it ? see below query


select  employee_name,
		department_id,
		salary,
		round(avg(salary) over(partition by department_id), 2) as "Avg Salary"
from _07_window_functions.employees;


-- display department wise total salary
select  employee_name,
		department_id,
		salary,
		sum(salary) over(partition by department_id) as "Total Salary"
from _07_window_functions.employees;


-- display department wise employeee count
select  employee_name,
		department_id,
		salary,
		count(*) over(partition by department_id) as "Dept-wise employee Count"
from _07_window_functions.employees;