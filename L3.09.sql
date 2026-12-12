SELECT customernew.cust_name, customernew.city, orders.ord_no, orders.ord_date, orders.purch_amt 
FROM customernew
LEFT JOIN orders ON customernew.customer_id = orders.customer_id 
ORDER BY orders.ord_date ASC;