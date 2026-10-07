-- update : it will not insert new data, it will update the existing data

-- 1. single row updation
update _12_dml.employees
set salary = 72000
where employee_id = 7;



-- 2. multiple rows updation
update _12_dml.employees
set salary = salary + 5000
where department_id =103;
