-- Truncate will remove all the rows
truncate table _11_ddl.projects;

select * from _11_ddl.projects;

/*
truncate : 
	-- rows will be removed but, table will reside
drop
	-- entire table will be removed
*/

drop table _11_ddl.high_salary_employees;

-- cascade : removes not only tables, but also objects that depend on that table