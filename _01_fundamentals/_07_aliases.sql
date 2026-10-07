select first_name as employee_name,  -- it imposes temporary names, if you remove underscore, it will throw you an error
        salary as monthly_salary 
        
from _01_fundamentals.employees;


-- alternate

select first_name as "Employee Name",
        salary as "Monthly Salary"
       
from _01_fundamentals.employees;