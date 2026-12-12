use school_db;
create or replace view Customer_Salesman_Same_City as
select c.customer_id,
       c.customer_name,
       s.salesman_id,
       s.salesman_name,
       c.customer_city
from customer c
join salesman s
on c.customer_city = s.salesman_city;

select * from Customer_Salesman_Same_City;