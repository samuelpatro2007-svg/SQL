select  employee_id,
		employee_name,
		email
from _09_indexes.employees
limit 20;



-- create a unique index on any column
create index email_idx
on _09_indexes.employees(email);  -- 10000


create unique index unique_email_idx
on _09_indexes.employees(email);  -- 3001



-- composite indexing  (multi column indexing) : created over multiple columns ( as a combined )
create index composite_idx
on _09_indexes.employees(department,city);


select  *
from _09_indexes.employees
where department ilike 'IT'
and city ilike 'Hyderabad';



-- partial indexing  : that contains only selected rows (based upon particular condition)
 
-- normal index
create index salary_idx
on _09_indexes.employees(salary);   -- creates index on 10,000 rows


create index partial_idx_it_salaries
on _09_indexes.employees(salary)
where department ilike 'IT';  -- this partial index only indexes IT employees


--  Expression indexing : involves the usage of any function or expression
select  *
from _09_indexes.employees
where employee_name  = 'employee_2';


select  *
from _09_indexes.employees
where lower(employee_name)  = 'employee_2';


create index expression_idx_emp_name
on _09_indexes.employees(lower(employee_name));  -- expression indexing



-- hash indexing  :  specially for quries involving equality (fast)

select  * 
from _09_indexes.employees
where department = 'IT';


create index hash_idx_dprt
on _09_indexes.employees
using hash(department);





