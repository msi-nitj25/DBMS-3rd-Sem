use school_db;
create or replace view salesman_order_summary as
select s.salesman_name,
       avg(o.order_amount) as average_order,
       sum(o.order_amount) as total_order
from salesman s
join orders o
on s.salesman_id = o.salesman_id
group by s.salesman_name;

select * from salesman_order_summary;