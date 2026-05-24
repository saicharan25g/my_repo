CREATE TABLE ucd.customer_data (
    id INT,
    name VARCHAR(50),
    city VARCHAR(50),
    amount INT
);

select * from ucd.customer_data

CREATE TABLE ucd.customer (
    id INT,
    name VARCHAR(50),
    city VARCHAR(50),
    amount INT
);
alter table ucd.customer add COLUMN load_date TIMESTAMP;
select * from ucd.customer
truncate table ucd.customer