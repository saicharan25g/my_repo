
---window_function


---------syntax

SELECT column,
window_function() OVER(
PARTITION BY column
ORDER BY column
)
FROM table;

------


SELECT emp_id, emp_dept, salary,
MAX(salary) OVER(PARTITION BY emp_dept) AS max_salary_in_dept
FROM ucd.employee;



alter table ucd.employee rename to employees;

--Find Highest Salary in Each Department
---row  um


WITH ranked_emp AS
(
SELECT emp_id,
       emp_dept,
       salary,
       ROW_NUMBER() OVER(PARTITION BY emp_dept ORDER BY salary DESC) AS rn
FROM ucd.employees
)

SELECT *
FROM ranked_emp
WHERE rn = 1;



---checking dublicate

WITH dup_check AS
(
SELECT customer_id,
       customer_name,
ROW_NUMBER() OVER(PARTITION BY customer_name ORDER BY customer_id) AS rn
FROM ucd.customer
)

SELECT *
FROM dup_check
WHERE rn > 1;

----it keeps all the colums which returns 1 
with cte as (
select  customer_name,count(customer_id)
from ucd.customer 
group by customer_name
having count(customer_id)>1)
select * from cte 

---

SELECT *
FROM
(
SELECT *,
ROW_NUMBER() OVER(ORDER BY emp_id) AS rn
FROM ucd.employees
) t
WHERE rn BETWEEN 1 AND 10;

----dense ranl
--Find the top(highest) priced product in each store using DENSE_RANK().  
WITH ranked_sales AS
(
SELECT store_name,
       product_name,
       price,
       DENSE_RANK() OVER(PARTITION BY store_name ORDER BY price DESC) AS rnk
FROM dbc.sales
)

SELECT *
FROM ranked_sales
WHERE rnk = 1;

-----lag
select * from ucd.sales 

SELECT sale_id,
       store_name,
       quantity,
	   sale_date,
       LAG(sales_amount) OVER(PARTITION BY store_name ORDER BY sale_date) as profit
FROM ucd.sales limit 10;


---lead
SELECT sale_id,
       store_name,
       quantity,
       LEAD(quantity) OVER(PARTITION BY store_name ORDER BY sale_id) AS next_quantity
FROM ucd.sales;



---proft and loss

SELECT sale_date,
       sales_amount,
       LAG(sales_amount) OVER(ORDER BY sale_date) AS prev_sales,
       CASE
           WHEN sales_amount > LAG(sales_amount) OVER(ORDER BY sale_date) THEN 'Profit'
           WHEN sales_amount < LAG(sales_amount) OVER(ORDER BY sale_date) THEN 'Loss'
           ELSE 'Same'
       END AS status
FROM ucd.sales;



