-- print detail for a particular index
SELECT *
from _09_indexes.employees
where employee_id = 5000;   -- t.c : o(logn)


-- searching using email-id
SELECT *
from _09_indexes.employees
where email = 'employee5000@ica.com';  -- t.c : o(n)   -- postgreSQl performs sequential scan


--select  schemaname,
--		tablename,
--		indexname,
--		indexdef
--from pg_indexes
--where schemaname ilike '_09_indexes';


select  count(*)
from _09_indexes.employees;


/*

index                       : we need it, to fetch somwthing fastly
default index in postgresql : B-tree index
sequential scan             : row  by row searching
primary key : automatically create a unique indexing system

*/



