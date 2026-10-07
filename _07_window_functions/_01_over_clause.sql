-- every emp name and his salary along with company avg salary
select  employee_name,
		salary,
		avg(salary)
from _07_window_functions.employees;  -- gives you the error

-- using subquires (solution)
select  employee_name,
		salary,
		(	
			select avg(salary) 
			from _07_window_functions.employees
		)
from _07_window_functions.employees;


-- using over() clause
select  employee_name,
		salary,
		avg(salary) over() as "Avg Salary of Company"
from _07_window_functions.employees;


-- this time, i need total salaries of the company along with employees names
select  employee_name,
		salary,
		sum(salary) over() as "Company Total Salaries"
from _07_window_functions.employees;
		


-- total number of employees
select  count(*) over(),
		employee_name
from _07_window_functions.employees;

-- salary diff of each employee, when compared to company avg salary
select  employee_name,
		salary,
		avg(salary) over(),
		salary - avg(salary) over() as "Diff"
from _07_window_functions.employees;


-- salary percentage each employeee of total payroll salary of company
select  employee_name,
		salary,
		sum(salary) over(),
		round ((salary*100)/sum(salary) over(),2 ) as "Percentage"
from _07_window_functions.employees;