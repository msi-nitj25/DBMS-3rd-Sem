select
customernew.cust_name,
customernew.city as customer_city,
orders.ord_no,
orders.ord_date,
orders.purch_amt

from customernew 
RIGHT JOIN orders 
    ON customernew.customer_id = orders.customer_id
    where customernew.grade is not null
    or  customernew.customer_id IS NULL;
