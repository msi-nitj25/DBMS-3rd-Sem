create or replace view highest_order_3times as
select s.salesman_name, s.salesman_id
from orders o
join salesman s on o.salesman_id = s.salesman_id
where o.order_amount =(select max(order_amount) from orders )
group by s.salesman_name, s.salesman_id
having count(o.order_number)>=3 ;


select* from highest_order_3times;