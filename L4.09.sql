create or replace view find_salesman as
select o.order_date, s.salesman_name, s.salesman_id
from orders o
join salesman s on o.salesman_id = s.salesman_id
where o.order_date In ('2012-08-17', '2012-10-10');


select* from find_salesman;