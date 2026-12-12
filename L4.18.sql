use school_db;
select salesman_name as name,
       'Salesman' as type
from salesman

union

select customer_name as name,
       'Customer' as type
from customer

order by name;