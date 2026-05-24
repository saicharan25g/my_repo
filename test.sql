CREATE TABLE dbc.sales (
    store_id INT,
    store_name VARCHAR(50),
    product_id INT,
    product_name VARCHAR(50),
    quantity INT,
    price NUMERIC(10,2)
);


select * from dbc.sales


---Retrieve all rows where the price is greater than the average price of all products in the sales table.

select * from dbc.sales where price >
(select avg(total_price) from 
(select sum(price) as total_price from dbc.sales)v );


SELECT *
FROM dbc.sales
WHERE price >
(
    SELECT AVG(price)
    FROM dbc.sales
);

--SQL Interview Tip 💡

--In SQL interviews, phrases matter a lot:

--Average price → AVG(price)

--Average sales per store → AVG(SUM(price))

--Average revenue per store → GROUP BY store


--Find the product_name and price for the product(s) that have the maximum price in the table.

CREATE TABLE ucd.gym (
    day INT,
    weight INT
);
INSERT INTO ucd.gym (day, weight) VALUES
(1, 50),
(2, 55),
(3, 60),
(4, 58),
(5, 62),
(6, 65);



WITH cte AS (
    SELECT *,
           LAG(weight) OVER (ORDER BY day) AS prev_weight
    FROM ucd.gym
),
flagged AS (
    SELECT *,
           CASE 
               WHEN weight > prev_weight THEN 0
               ELSE 1
           END AS flag
    FROM cte
),
grp AS (
    SELECT *,
           SUM(flag) OVER (ORDER BY day) AS grp_id
    FROM flagged
)
SELECT *
FROM grp;
select * from ucd.gym





elect product_name,price from dbc.sales

select product_name,max(pric)


