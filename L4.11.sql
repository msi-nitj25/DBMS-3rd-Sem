use school_db;
create or replace view order_per_days as
select 
    o.order_date,
    count(*) as number_of_orders
from orders o
group by o.order_date;

select * from order_per_days;