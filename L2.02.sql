use school_db;
DROP TABLE IF EXISTS customer2;
CREATE TABLE customer2 (
    customer_id INT PRIMARY KEY,
    cust_name VARCHAR(30),
    city VARCHAR(30),
    grade INT,
    salesman_id INT
);
INSERT INTO customer2 (customer_id, cust_name, city, grade, salesman_id) VALUES
(3002, 'Nick Rimando', 'New York', 100, 5001),
(3007, 'Brad Davis', 'New York', 200, 5001),
(3005, 'Graham Zusi', 'California', 200, 5002),
(3008, 'Julian Green', 'London', 300, 5002),
(3004, 'Fabian Johnson', 'Paris', 300, 5006),
(3009, 'Geoff Cameron', 'Berlin', 100, 5003),
(3003, 'Jozy Altidor', 'Moscow', 200, 5007),
(3001, 'Brad Guzan', 'London', NULL, 5005);

select count(cust_name) from customer2 ;
select count(cust_name) from customer2 where not grade='NULL' ;
SELECT city, MAX(grade) FROM customer2 GROUP BY city;

SELECT city, cust_name, grade 
FROM customer2 
WHERE (city, grade) IN (
    SELECT city, MAX(grade) 
    FROM customer2 
    GROUP BY city
);
