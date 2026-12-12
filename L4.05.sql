create or replace view daily_order_tracking as
select 
order_date,
count(distinct customer_id) as num_of_customer,
count(distinct salesman_id) as num_of_salesman,
avg(order_amount) as avg_amount,
sum(order_amount) as total_amount
from orders
group by order_date;

select* from daily_order_tracking;