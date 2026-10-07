-- regular method

select salary
from _02_filtering.employees
where (salary >= 55000 and salary <=80000);


select *
from _02_filtering.employees
where salary between 55000 and 90000;

-- between is inclusive on both boundaries


-- Q: employees who joined in 2024
select *
from _02_filtering.employees
where hire_date between '2024-01-01' and '2024-12-31';


-- Q : based on emp_id
select *
from _02_filtering.employees
where employee_id  between 3 and 7;


-- NOT Between

select *
from _02_filtering.employees
where employee_id  not between 3 and 7;


-- Q : does this between or bot between works on strings ?
-- A : yes, they work lexographically (dictionary order)(alphabetically)


select *
from _02_filtering.employees
where first_name  between 'a' and 's';


--  uses : ranges : dates, salaries, ids etc...

