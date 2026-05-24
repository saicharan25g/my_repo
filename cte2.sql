----syntax

WITH cte_name AS (
    SELECT *
    FROM ucd.customer
    WHERE country  is null
)
SELECT *
FROM cte_name;

--WITH → starts the CTE

--cte_name → name of the temporary result

--The query inside () → defines the data

--then you use it in the main query

select * from ucd.employee


insert into ucd.employee (emp_id,emp_name,salary,emp_dept) values (1,'RAM',5000,'IT'),
 (2,'SITA',7000,'HR'),
 (3,'LAKSHMAN',8000,'IT'),
 (4,'HANUMAN',6000,'HR');


--Find employees whose salary is greater than the average salary.




with cte as (select avg(salary) as avg_salary from ucd.employee)
select * from ucd.employee where salary > (select avg_salary)







