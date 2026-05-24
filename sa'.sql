select * from ucd.sales

with cte as 
(
select product_name,sale_id,sum(sales_amount)  as total_sales_per_product 
from ucd.sales 
group by product_name,sale_id
),
x as 
(select *,row_number () over(partition by (product_name) order by total_sales_per_product desc ) as rn from 
cte) 
select * from x where rn <=3;

--Find all rows where salary is greater than the previous row
with cte as (select *,lag(salary,1) over (order by emp_id) as perv1 from ucd.employees) select * from cte where salary >perv1

---salary is greater than both previous AND next
with cte as (select *,
               lag(salary,1) over (order by emp_id) as perv1,
                  lead(salary,1) over(order by emp_id) as above1
				      from ucd.employees) 
					  select * 
					  from cte 
					  where salary >perv1 and salary> above1



---Find continuous increasing sequences

select * from ucd.employees


with cte as (select emp_id,salary,
lag(salary,1) over (order by emp_id) as p1 from ucd.employees  group by emp_id,salary) 

select * from cte where salary > p1



WITH cte AS (
    SELECT *,
           LAG(salary) OVER (ORDER BY emp_id) AS prev_salary
    FROM ucd.employees
),
flagged AS (
    SELECT *,
           CASE 
               WHEN salary > prev_salary THEN 0
               ELSE 1
           END AS is_new_group
    FROM cte
),
grp AS (
    SELECT *,
           SUM(is_new_group) OVER (ORDER BY emp_id) AS grp_id
    FROM flagged
)
SELECT 
    MIN(emp_id) AS start_id,
    MAX(emp_id) AS end_id
FROM grp
GROUP BY grp_id;