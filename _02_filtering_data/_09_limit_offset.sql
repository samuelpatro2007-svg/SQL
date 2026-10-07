select *
from _02_filtering.employees

limit 3  -- limit tells the postgresql return only this many rows


-- top 7 salaried employees
select *
from _02_filtering.employees
order by salary desc
limit 7;

-- offset
select *
from _02_filtering.employees
order by salary desc
offset 5;  -- you skip the first 5 rows, and retun everything else


-- limit + offset
select *
from _02_filtering.employees
limit 5
offset 5;  -- skips the first 5 rows   (pagination concept)


-- limit + where  (top 3 salaried persons in IT)
select  first_name ,
		department,
		salary
from _02_filtering.employees
where department = 'IT'
order by salary desc
limit 3;

-- 

