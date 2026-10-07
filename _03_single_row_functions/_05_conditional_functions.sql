-- similar to if-else conditions

-- 1. case   (if-else)
select  employee_id,
		first_name,
		salary,
		case
			when salary >= 70000 then 'High Salary'
			when salary >= 60000 then 'Medium Salary'
			else 'Low Salary'
		end as salary_category
from _03_single_row_functions.employees;


select  employee_id,
		first_name,
		salary,
		case
			when true then 'High Salary'
			when salary >= 60000 then 'Medium Salary'
			else 'Low Salary'
		end as salary_category
from _03_single_row_functions.employees;


select  employee_id,
		first_name,
		salary,
		case
			when experience_years >=10  then 'Senior'
			when experience_years >=10  then 'Medium Salary'
			else 'Low Salary'
		end as salary_category
from _03_single_row_functions.employees;
		
-- coalesce : dealing with defaults
select  employee_id,
		first_name,
		bonus,
		coalesce(bonus,0) as updated_bonus
from _03_single_row_functions.employees;
		
-- nullif -- used in zero division error mainly
select nullif(100,101);

select nullif(100,100);

select 100/nullif(bonus,0);   -- whenver bonus is zero, it will throw a null value

select 100/nullif(0,0);

-- greatest

select greatest(10,20,34,17);
select least(10,20,17,-9,34);

