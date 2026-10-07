/*
Logical operators : used to connect multiple conditions
    e.g., AND : both conditions should be TRUE
          OR : atleast one condition should be TRUE
          NOT : reverses the result
*/
-- 1. AND (logical operator)
/*
    select 
    from
    where condition1 AND condition2
*/

select * 
FROM _02_filtering.employees
where department = 'IT' AND salary > 60000;

-- 2. OR (logical operator)

select * 
FROM _02_filtering.employees
where department = 'IT' OR salary > 60000;


-- 3. NOT (logical operator)
select * 
FROM _02_filtering.employees
where not department = 'HR';


-- Q : write a query by not using the 'not' keyword, but implememt its functionality

select * 
FROM _02_filtering.employees
where department <> 'IT';

-- Q : Combinations (AND, OR)
-- Employees who are belong to either HR or IT and earns atleast 50,000

select *
from _02_filtering.employees
where (department = 'IT' or department ='HR') and salary>=50000;




/*
1. Employees from IT who earns more than 55,000
2. employees from IT and HR
3. Employees not in Marketing department
4. employees hired after particular date
5. employess not in particular department and yet earns more than 80000


*/