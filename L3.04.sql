SELECT 
    customernew.cust_name AS customer_name, 
    salesman.name AS salesman_name, 
    salesman.commission,
    salesman.city,
    customernew.city
FROM customernew
INNER JOIN salesman 
    ON customernew.salesman_id = salesman.salesman_id
    
WHERE salesman.commission > 0.12
and customernew.city != salesman.city;