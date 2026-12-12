USE school_db;
DROP TABLE IF EXISTS orders2;
CREATE TABLE orders2 (
    ord_no INT PRIMARY KEY,
    purch_amt FLOAT,
    ord_date DATE,
    customer_id INT,
    salesman_id INT
);
INSERT INTO orders2 (ord_no, purch_amt, ord_date, customer_id, salesman_id) VALUES
(70001, 150.5, '2012-10-05', 3005, 5002),
(70009, 270.65, '2012-09-10', 3001, 5005),
(70002, 65.26, '2012-10-05', 3002, 5001),
(70004, 110.5, '2012-08-17', 3009, 5003),
(70007, 948.5, '2012-09-10', 3005, 5002),
(70005, 2400.6, '2012-07-27', 3007, 5001),
(70008, 5760, '2012-09-10', 3002, 5001);

SELECT ord_date, salesman_id, ord_no, purch_amt FROM orders2;

SELECT * FROM orders2;

SELECT DISTINCT salesman_id FROM orders2;

SELECT ord_no, ord_date, purch_amt FROM orders2 WHERE salesman_id = 5001;