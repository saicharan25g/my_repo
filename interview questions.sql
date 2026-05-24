---Question 1: Top N per Group (Must Know)

---👉 Problem:

---You have a sales table:

---s-ales(order_id, product_id, category, sales_amount)

--👉 Get top 3 products per category based on total sales_amount

--💡 What interviewer expects:

--Aggregation + Window function

--Clean logic
/*🧪 1. Top Products per Category (Scenario)
💼 Scenario:

You are working as a Data Analyst in an e-commerce company.

The business team asks:

👉 “We want to identify the top 3 best-performing products in each category based on total revenue so we can promote them.”

🧠 What they expect:

Aggregate sales */

--Rank within each category
---✅ Try Yourself First
------------✔️ Solution:
WITH product_sales AS (
    SELECT 
        product_name,
        sale_id,
        SUM(sales_amount) AS total_sales
    FROM ucd.sales
    GROUP BY product_name, sale_id
),
ranked AS (
    SELECT *,
           ROW_NUMBER() OVER (
               PARTITION BY product_name 
               ORDER BY total_sales DESC
           ) AS rn
    FROM product_sales
)
SELECT *
FROM ranked
WHERE rn <= 3;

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


select * from ucd.sales

--🧪 Question 2: Second Highest Salary per Department

--👉 Table:

---employees(emp_id, dept_id, salary)

--👉 Get 2nd highest salary in each department

----✔️ Solution:
SELECT *
FROM (
    SELECT *,
           DENSE_RANK() OVER (
               PARTITION BY dept_id 
               ORDER BY salary DESC
           ) AS rnk
    FROM employees
) t
WHERE rnk = 2;
----🧪 Question 3: Customers Who Purchased in Consecutive Months

---👉 Table:

---orders(customer_id, order_date)

----👉 Find customers who made purchases in 2 consecutive months

--✔️ Solution:
WITH monthly_orders AS (
    SELECT 
        customer_id,
        DATE_TRUNC('month', order_date) AS month
    FROM orders
    GROUP BY customer_id, DATE_TRUNC('month', order_date)
),
ranked AS (
    SELECT *,
           LAG(month) OVER (
               PARTITION BY customer_id 
               ORDER BY month
           ) AS prev_month
    FROM monthly_orders
)
SELECT customer_id
FROM ranked
WHERE month = prev_month + INTERVAL '1 month';

---🧪 Question 4: Find Duplicate Records

--👉 Table:

---users(user_id, email)

---👉 Find duplicate emails

---✔️ Solution:

SELECT email
FROM users
GROUP BY email
HAVING COUNT(*) > 1;

----🧪 Question 5: Running Total (Very Important)

--👉 Table:

---transactions(txn_date, amount)

---👉 Calculate cumulative sum of amount by date

---✔️ Solution:

SELECT 
    txn_date,
    SUM(amount) OVER (
        ORDER BY txn_date
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS running_total
FROM transactions;

---🧠 What You Just Covered

---Window Functions (core of interviews)

---CTE usage

--Ranking logic

---Real business scenarios

/*


Pick top 3

🧪 2. Second Highest Salary (Scenario)
💼 Scenario:

You are in the HR analytics team.

Manager asks:

👉 “For budgeting purposes, we need to know the second highest paid employee in each department.”

🧠 Expectation:

Compare salaries within department

Rank them

Pick 2nd

🧪 3. Consecutive Month Customers (Scenario)
💼 Scenario:

You are working in a subscription-based company (like Netflix / Swiggy One).

Marketing team asks:

👉 “Find customers who made purchases in consecutive months, as they are more likely to be loyal users.”

🧠 Expectation:

Convert dates → months

Compare current vs previous month

Identify continuity

🧪 4. Duplicate Emails (Scenario)
💼 Scenario:

You are a data engineer cleaning user data.

You notice possible duplicates and product team asks:

👉 “Identify emails that are associated with multiple accounts, so we can fix data quality issues.”

🧠 Expectation:

Group by email

Find duplicates

🧪 5. Running Total (Scenario)
💼 Scenario:

You are in the finance team.

They ask:

👉 “We want to track how revenue is accumulating day by day.
Can you calculate a running total of daily transactions?”

🧠 Expectation:

Order by date

Cumulative sum */




---“For each salesperson, on which date did they first reach ₹100,000 in total sales?”

WITH cte AS (
    SELECT *,
           SUM(amount) OVER (
               PARTITION BY salesperson_name
               ORDER BY sale_date
           ) AS run_total
    FROM sales_data
)
SELECT salesperson_name, sale_date
FROM (
    SELECT *,
           ROW_NUMBER() OVER (
               PARTITION BY salesperson_name
               ORDER BY sale_date
           ) AS rn
    FROM cte
    WHERE run_total >= 100000
) t
WHERE rn = 1;




/*Write a solution to find all dates' id with higher temperatures compared to i
ts previous dates (yesterday). Return the result table in any order. The result format is in
the following example. Example 1: Input: Weather table:
+----+------------+-------------+ 
| id | recordDate | temperature | 
+----+------------+-------------+ 
| 1 | 2015-01-01 | 10 | 
| 2 | 2015-01-02 | 25 | 
| 3 | 2015-01-03 | 20 | 
| 4 | 2015-01-04 | 30 | 
+----+------------+-------------+
Output: +----+ 
| id |
+----+ 
| 2 |
| 4 | 
+----+
Explanation:
In 2015-01-02, the temperature was higher than the previous day (10 -> 25). 
In 2015-01-04, the temperature was higher than the previous day (20 -> 30). */

---normal

SELECT w1.id
FROM Weather w1
JOIN Weather w2
ON w1.recordDate = w2.recordDate + INTERVAL '1 day'
WHERE w1.temperature > w2.temperature;


--cte window

WITH cte AS (
    SELECT id, recordDate, temperature,
    LAG(temperature) OVER (ORDER BY recordDate) AS prev_temp,
    LAG(recordDate) OVER (ORDER BY recordDate) AS prev_date
FROM Weather
)
SELECT id FROM cte
WHERE prev_temp < temperature
AND recordDate - prev_date = 1;