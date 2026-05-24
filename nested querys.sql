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



select product_name,price from dbc.sales where (price) in
(select max(price) as max_price from dbc.sales )

---Display all sales records where the quantity is greater than the quantity sold for the product 'Mouse'.

select * from dbc.sales where quantity >
(select * from dbc.sales where product_name ='Mouse');

SELECT *
FROM dbc.sales
WHERE quantity >
(
    SELECT *
    FROM dbc.sales
    WHERE product_name = 'Mouse'
    LIMIT 1
);

--What happens here

--Subquery returns the quantity for Mouse.
--Example:

--product_name	quantity
--Mouse	20
--quantity > 20

--So rows where quantity is greater than Mouse quantity will appear.

---List the store_name and product_name 
---for sales where the price is greater than the average price of products sold in store_id = 1.
select store_name,product_name from dbc.sales where price >
(select  avg(price) as avd_price_of_store_id_1 from dbc.sales where store_id=1 )



--Retrieve all rows where the store_id belongs to stores that sold more than 15 units of any product.

select * from dbc.sales where store_id in 
(select store_id from dbc.sales where store_name in (select store_name 
from dbc.sales  where  quantity> 15)) ;


-----Retrieve the product_name and price of the second highest priced product in the sales table.

select product_name,price 
from dbc.sales 
where price < (select  max(price) as 
                        highest_price from dbc.sales  
						  order by highest_price desc ) order by price desc limit 1



select * from (select  product_name,max(price) as 
                        highest_price from dbc.sales 
						group by product_name
						order by highest_price desc) x where  highest_price < 78000 limit 1;                               


SELECT product_name, price
FROM dbc.sales
WHERE price =

(
    SELECT MAX(price)
    FROM dbc.sales
    WHERE price <
    (
        SELECT MAX(price)
        FROM dbc.sales
    )
);


--Return store_name and total sales amount for stores whose
--total sales value is greater than the average total sales of all stores.

---(sales value = quantity × price)

select store_name,sum(quantity*price) as total_sales
from dbc.sales
group by store_name
having sum(quantity*price) = (select sum(quantity*price) as total_sales_value 
                                   from dbc.sales
								     having sum(quantity*price)  >
                                                                   (select avg(quantity*price) as avg_sales_value 
																        from dbc.sales));




select sum(quantity*price) as total_sales from dbc.sales  having sum(quantity*price) >
 (select avg (total_sales_value) as avg_of_total_sales 
 from (select sum(quantity*price) as total_sales_value 
                from dbc.sales group by store_name))

SELECT store_name, SUM(quantity*price) AS total_sales
FROM dbc.sales
GROUP BY store_name
HAVING SUM(quantity*price) >
(
    SELECT AVG(store_total)
    FROM
    (
        SELECT SUM(quantity*price) AS store_total
        FROM dbc.sales
        GROUP BY store_name
    ) x
);

--Stores That Sold the Most Expensive Product

---Retrieve store_name and product_name where the store sold the most expensive product available in the entire table.




select store_name,product_name from dbc.sales where price=(select max(price) as price
from dbc.sales 
group by product_name 
order by price desc 
limit 1)


---Find product_name that are sold in all stores.

select * from dbc.sales
select count(product_id) 
from dbc.sales 
having count(product_id) >1 order by store_name


SELECT product_name
FROM dbc.sales
GROUP BY product_name
HAVING COUNT(DISTINCT store_id) =
(
    SELECT COUNT(DISTINCT store_id)
    FROM dbc.sales
);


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

