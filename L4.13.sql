use school_db;
create or replace view salesman_more_than_one_customer as
select s.salesman_id,
       s.salesman_name,
       count(c.customer_id) as customer_count
from salesman s
join customer c
on s.salesman_id = c.salesman_id
group by s.salesman_id, s.salesman_name
having count(c.customer_id) > 1;

select * from salesman_more_than_one_customer;