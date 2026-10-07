select *
from _02_filtering.employees
where department in ('IT', 'HR','Marketing');

/*
internally this is.,

department = 'IT' or
department = 'HR or
department = 'Marketing'

*/

select *
from _02_filtering.employees
where employee_id  in (1,7,9);


select *
from _02_filtering.employees
where hire_date  in ('2024-01-05');


-- NOT IN

select *
from _02_filtering.employees
where employee_id  not in (1,7,9);
