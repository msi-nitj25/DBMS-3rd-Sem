select
salesman.name as salesman_name ,
customernew.cust_name as customer_name ,
orders.ord_no as order_number,
orders.purch_amt as order_amount,
customernew.grade

from salesman

left join customernew on customernew.salesman_id=salesman.salesman_id
left join orders on customernew.customer_id=orders.customer_id
and orders.purch_amt >=2000 and customernew.grade is not null ;