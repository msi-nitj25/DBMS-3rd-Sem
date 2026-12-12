SELECT * 
FROM salesman 
CROSS JOIN customernew 
WHERE salesman.city IS NOT NULL;