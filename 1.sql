select * from ucd.customer;
select phone_id,count(phone_number) from ucd.phone grou;

alter table ucd.customer add column customer_phone_num  integer;rollback;
alter table ucd.customer add column address  character varying ;rollback;

select count(*) from ucd.customer where customer_name like  'N%';

insert into ucd.customer  (customer_id,customer_phone_num)  
select p.cust_id,p.phone_number  
from ucd.phone p 
where exists (select c.customer_id,c.customer_phone_num from ucd.customer c 
where p.cust_id=c.customer_id)ON CONFLICT (customer_id) DO NOTHING;

select cust_id,phone_number from ucd.phone order by cust_id;