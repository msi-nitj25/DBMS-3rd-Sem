create or replace view highest_order_salesman as
select o.order_date, s.salesman_name, o.order_amount
from orders o
join salesman s on o.salesman_id = s.salesman_id
where o.order_amount =(select max(order_amount) from orders );


select* from highest_order_salesman;