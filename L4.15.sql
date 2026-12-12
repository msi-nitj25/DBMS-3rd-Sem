use school_db;
select s.salesman_name as name,
       s.salesman_id as number
from salesman s
join orders o
on s.salesman_id = o.salesman_id
group by s.salesman_id, s.salesman_name
having count(*) > 1

union

select c.customer_name as name,
       c.customer_id as number
from customer c
join orders o
on c.customer_id = o.customer_id
group by c.customer_id, c.customer_name
having count(*) > 1

order by name;