/*
    Syntax :
        Select column_list
        from table_name
        where condition

After you apply the where clause, you will get filtered data

where will not change the original table data

*/

select * 
FROM _02_filtering.employees
where department = 'IT';


select * 
from _02_filtering.employees
where salary>70000;


-- where is used for searching purpose