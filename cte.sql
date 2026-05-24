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

insert into ucd.employee (emp_id,emp_name,salary,emp_dept) values (5,'ravn',9000,'IT');
--Find employees whose salary is greater than the average salary.

--sub query 
select * from ucd.employee where salary > (select avg(salary) as avg_salary from ucd.employee)


---cte 
with cte as (select avg(salary) as avg_salary from ucd.employee)
select * from ucd.employee where salary > (select avg_salary from cte)


---Find the Highest Sales Store

WITH store_sales AS (
    SELECT store_name, SUM(price) AS total_sales
    FROM dbc.sales
    GROUP BY store_name
)

SELECT *
FROM store_sales
WHERE total_sales = (
    SELECT MAX(total_sales)
    FROM store_sales
);


---sub query
SELECT store_name, SUM(price) AS total_sales
FROM dbc.sales
GROUP BY store_name
HAVING SUM(price) = (
    SELECT MAX(total_sales)
    FROM (
        SELECT store_name, SUM(price) AS total_sales
        FROM dbc.sales
        GROUP BY store_name
    ) t
);

-------Calculate total sales per store
--Return stores where total sales > 9200


----sub query 
select store_name,sum(price) as total_sales_per_store
from dbc.sales
group by store_name
having sum(price)> '92000'



------cte

with cte as (select store_name,sum(price) as total_sales_per_store
from dbc.sales
group by store_name)
select store_name from cte where total_sales_per_store > '92000'


------------Using CTE, find the store with the highest total sales.

---subquery
select store_name,sum(price) as sales from dbc.sales group by store_name having sum(price) = 
(select max(total_sales) as highest_total_sales from
(select sum(price) as total_sales from dbc.sales group by store_name)x)

---cte

with total_sales_per_store as
(select store_name,sum(price) as total_sales
from dbc.sales
group by store_name)
(select * from total_sales_per_store 
where total_sales = 
(select max(total_sales) as highest_total_sales
from total_sales_per_store))
 
-----best one
WITH total_sales_per_store AS
(
SELECT store_name, SUM(price) AS total_sales
FROM dbc.sales
GROUP BY store_name
)

SELECT store_name, total_sales
FROM total_sales_per_store
ORDER BY total_sales DESC
LIMIT 1;

---Calculate total sales per store
--Calculate the average of those total sales
--Return stores whose total sales are greater than the average total sales

select store_name ,sum(price) as total_sales_per_store
from dbc.sales 
group by store_name
having sum(price) >
(select avg(total_sales_per_store) as avg_total_sales_per_store 
from 
(select store_name ,sum(price) as total_sales_per_store
from dbc.sales 
group by store_name) sales_per_store)

-----cte
---Calculate total sales per store
--Calculate the average of those total sales
--Return stores whose total sales are greater than the average total sales

with total_sales_per_store as (select store_name ,sum(price) as total_sales_per_store
from dbc.sales 
group by store_name) 
(select store_name ,sum(price) as total_sales_per_store
from dbc.sales 
group by store_name
having sum(price) >
(select avg(total_sales_per_store) as avg_total_sales_per_store 
from total_sales_per_store ))


WITH total_sales_per_store AS (
    SELECT store_name, SUM(price) AS total_sales_per_store
    FROM dbc.sales
    GROUP BY store_name
)

SELECT store_name, total_sales_per_store
FROM total_sales_per_store
WHERE total_sales_per_store >
(
    SELECT AVG(total_sales_per_store)
    FROM total_sales_per_store
);



--Using CTE, find the highest salary in each department.
select * from ucd.employee


select emp_dept,max(salary) from ucd.employee group by emp_dept 

with cte as (select * from ucd.employee)
select emp_dept,max(salary) from cte group by emp_dept



