use school_db;
select o.order_date,
       s.salesman_name,
       o.order_amount
from orders o
join salesman s
on o.salesman_id = s.salesman_id
where o.order_amount = (
    select max(o1.order_amount)
    from orders o1
    where o1.order_date = o.order_date
)
or o.order_amount = (
    select min(o2.order_amount)
    from orders o2
    where o2.order_date = o.order_date
)
order by o.order_amount asc;