-- joins : combining rows from multiple tables based upon a particular condition

-- 1. inner join : only common rows

-- i need empolyee name with department name
select  e.first_name,
		d.department_name
from _05_joins.employees e 
inner join _05_joins.departments d
on e.department_id = d.department_id;


-- i need emp name, salary, dept name
select  e.first_name,
	 	e.salary,
	 	d.department_name
from _05_joins.employees e 
inner join _05_joins.departments d
on e.department_id = d.department_id;



/* 
Tasks :
	 * 1. emp name along with department location
	 * 2. all employee info with dept name
	 * 3. employes name , dept id, dept name working in IT department
	 * 4. groupby + join  (salaries by dept wise) total salary
	 * 5. groupby + having + join (departments with more than 1 employee)
	 * 6. orderby + join  (projects with emp name)
*/