select 
salesman.name as salesman_name,
customernew.cust_name as customer_name,
orders.ord_no as orders_number ,
orders.purch_amt as order_amount

from salesman
left join customernew on customernew.salesman_id=salesman.salesman_id
left join orders on orders.customer_id=customernew.customer_id

