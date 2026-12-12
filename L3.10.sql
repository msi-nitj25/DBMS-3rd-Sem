SELECT 
customernew.cust_name, customernew.city as customer_city, orders.ord_no, orders.ord_date,
orders.purch_amt ,salesman.name as salesman_name ,salesman.commission

FROM customernew 
LEFT JOIN orders ON customernew.customer_id = orders.customer_id 
LEFT JOIN salesman ON customernew.salesman_id = salesman.salesman_id 
ORDER BY orders.ord_date ASC;