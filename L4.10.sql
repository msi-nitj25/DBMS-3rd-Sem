create or replace view find_salesman2 as
select o.order_date, s.salesman_name, s.salesman_id
from orders o
join salesman s on o.salesman_id = s.salesman_id
where o.order_date='2012-10-10';


select* from find_salesman2;