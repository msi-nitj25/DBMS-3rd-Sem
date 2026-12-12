create or replace view order_details as

select 
salesman.salesman_name,
customer.customer_name,
orders.order_number

from orders
join customer on orders.customer_id=customer.customer_id 
join salesman on customer.salesman_id=salesman.salesman_id
order by order_number ASC;


select* from order_details;
