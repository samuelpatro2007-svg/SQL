explain analyze
SELECT  * 
FROM _09_indexes.employees
where email = 'employee5000@ica.com';

-- creating custom index
create index emp_email_idx
on _09_indexes.employees(email);

--select  schemaname,
--		tablename,
--		indexname,
--		indexdef
--from pg_indexes
--where schemaname ilike '_09_indexes';


SELECT  * 
FROM _09_indexes.employees
where email = 'employee5000@ica.com';

explain analyze
SELECT  * 
FROM _09_indexes.employees
where email = 'employee5000@ica.com';


-- drop a particular index
drop index if exists _09_indexes.emp_email_idx;



