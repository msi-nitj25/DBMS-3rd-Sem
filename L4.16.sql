use school_db;
select customer_name,
       customer_city,
       rating,
       'High Rating' as rating_status
from customer
where rating >= 200

union

select customer_name,
       customer_city,
       rating,
       'Low Rating' as rating_status
from customer
where rating < 200;