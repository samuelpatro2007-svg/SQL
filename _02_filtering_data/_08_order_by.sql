SELECT *
FROM _02_filtering.employees
order by salary;


SELECT *
FROM _02_filtering.employees
order by salary ASC;


SELECT *
FROM _02_filtering.employees
order by salary DESC;



-- select only some columns
select  employee_id,
		first_name,
		salary
from _02_filtering.employees
order by salary;

-- apply the same formula for hire date (asc, desc)





-- multi-column sorting

-- department wise sorting
select  employee_id,
		first_name,
		salary
from _02_filtering.employees
order by department, salary DESC;


-- using column number (not recommended)

select  employee_id,
		first_name,
		salary
from _02_filtering.employees
order by 3 ASC;


-- orderby + where
select  first_name,
		department,
		salary
from _02_filtering.employees
where department = 'IT'
order by salary desc;


-- orderby with nulls
select first_name,
	   bonus
from _02_filtering.employees
order by bonus;


-- bring all nulls to the top
select first_name,
	   bonus
from _02_filtering.employees
order by bonus nulls first;


-- bring all nulls to the last
select first_name,
	   bonus
from _02_filtering.employees
order by bonus nulls last;


