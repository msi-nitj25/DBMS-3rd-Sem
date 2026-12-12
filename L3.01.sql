SELECT 
    salesman.name AS salesman_name,
    customernew.cust_name AS customer_name,
    salesman.city,
    customernew.city
FROM
    salesman
        INNER JOIN
    customernew ON salesman.city = customernew.city;