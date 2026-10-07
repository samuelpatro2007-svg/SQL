-- self join

select  e.first_name as "Employee",
		m.first_name as "Manager"
from _05_joins.employees e 
left join _05_joins.employees m
on e.manager_id = m.employee_id;



-- employees without managers
select  e.first_name as "Employee",
		m.first_name as "Manager"
from _05_joins.employees e 
left join _05_joins.employees m
on e.manager_id = m.employee_id
where e.manager_id is null;


-- display the managers and number of employees reporting to them
select  m.first_name as Manager,
		count(e.employee_id) as "Reporting employees"
from _05_joins.employees e 
inner join _05_joins.employees m
on e.manager_id = m.employee_id
group by  m.first_name;


-- display the managers having more than 2 reporting employees

select  m.first_name as Manager,
		count(e.employee_id) as "Reporting employees"
from _05_joins.employees e 
inner join _05_joins.employees m
on e.manager_id = m.employee_id
group by  m.first_name
having count(e.employee_id)>2;



-- display employees who earn more than their managers
 
select  e.first_name as Employee,
		m.first_name as Manager,
		e.salary as "employee salary",
		m.salary as "manager salary"
from _05_joins.employees e 
inner join _05_joins.employees m
on e.manager_id = m.employee_id
where m.salary < e.salary;