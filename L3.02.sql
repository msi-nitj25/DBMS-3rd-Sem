SELECT 
    salesman.name AS salesman_name, 
    customernew.cust_name AS customer_name
FROM salesman 
INNER JOIN customernew 
    ON salesman.salesman_id = customernew.salesman_id;