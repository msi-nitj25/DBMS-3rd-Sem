use school_db;
DROP TABLE IF EXISTS orders;

CREATE TABLE orders (
    ord_no INT PRIMARY KEY,
    purch_amt FLOAT,
    ord_date DATE,
    customer_id INT,
    salesman_id INT
);

INSERT INTO orders (ord_no, purch_amt, ord_date, customer_id, salesman_id) VALUES
(70001, 150.5, '2012-10-05', 3005, 5002),
(70009, 270.65, '2012-09-10', 3001, 5005),
(70002, 65.26, '2012-10-05', 3002, 5001),
(70004, 110.5, '2012-08-17', 3009, 5003),
(70007, 948.5, '2012-09-10', 3005, 5002),
(70005, 2400.6, '2012-07-27', 3007, 5001),
(70008, 5760, '2012-09-10', 3002, 5001),
(70010, 1983.43, '2012-10-10', 3004, 5006);

SELECT SUM(purch_amt)FROM orders;
SELECT AVG(purch_amt)FROM orders;
SELECT count( distinct salesman_id)FROM orders;
SELECT MAX(purch_amt)FROM orders;
SELECT MIN(purch_amt)FROM orders;

SELECT customer_id, MAX(purch_amt) FROM orders
GROUP BY customer_id;

SELECT customer_id , ord_date, MAX(purch_amt) FROM orders
GROUP BY customer_id , ord_date ;

SELECT customer_id, ord_date, MAX(purch_amt) FROM orders
GROUP BY customer_id, ord_date
HAVING MAX(purch_amt) IN (2000, 3000, 5760, 6000);

SELECT customer_id, ord_date, MAX(purch_amt) FROM orders
GROUP BY customer_id, ord_date 
having MAX(purch_amt) between 2000 and 6000;

SELECT customer_id , MAX(purch_amt) FROM orders
where ord_date='2012-09-10'
GROUP BY customer_id  ;

SELECT salesman_id, MAX(purch_amt) FROM orders
WHERE ord_date = '2012-09-10'
GROUP BY salesman_id;

select customer_id ,max(purch_amt) from orders
where customer_id between 3002 and 3007
group by customer_id;

select customer_id ,max(purch_amt) from orders
where customer_id between 3002 and 3007
group by customer_id
having max(purch_amt)>1000;

select count(*) from orders
where ord_date='2012-08-17' ;

SELECT ord_date, salesman_id, COUNT(*) FROM orders 
GROUP BY ord_date, salesman_id;

SELECT salesman_id, COUNT(*) FROM orders 
WHERE ord_date = '2012-08-17'
GROUP BY salesman_id ;

