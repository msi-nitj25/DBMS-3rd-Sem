select 
orders.ord_no  as order_no ,
orders.ord_date as order_date,
orders.purch_amt as order_amount ,
salesman.name as salesman_name ,
customernew.cust_name as cutomer_name ,
salesman.commission 
 from orders
 inner join customernew on orders.customer_id=customernew.customer_id 
 inner join salesman on salesman.salesman_id=orders.salesman_id
