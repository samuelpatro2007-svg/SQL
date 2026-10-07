/*
Except : it will return the rows that exist in the first query and not at all in 2nd query 

*/

select employee_id
from _10_set_operators.employees_2025
except
select employee_id
from _10_set_operators.employees_2026
order by employee_id;



select employee_id
from _10_set_operators.employees_2026
except
select employee_id
from _10_set_operators.employees_2025
order by employee_id;






/*
 UNION :  A + B ( combines and give everything, except duplicates rows )
 
 
 UNION ALL :  A + B ( combines and give everything with duplicates rows )
 
 
 INTERSECT :  common rows
 

 EXCEPT :  A - B  ( rows in A, but not in B )
 
 
*/
