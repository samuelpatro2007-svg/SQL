-- delete : it can only delete the exiting rows

-- 1. delete single row
delete from _12_dml.employees 
where employee_id = 7;


-- 2. delete multiple rows
delete from _12_dml.employees 
where department_id = 103;


-- 3. delete and return the deleted rows
delete from _12_dml.employees 
where salary <60000
returning *;
