use school_db;
CREATE TABLE Salesmans (
salesman_ID INT PRIMARY KEY,
name VARCHAR(30),
city VARCHAR(30),
commission FLOAT
);
INSERT INTO salesmans( salesman_ID ,name ,city,commission ) VALUES
(5001,'James Hoog','New York',0.15),
(5002,'Nail Knite','Paris',0.15),
(5003,'Pit Alex','London',0.15),
(5004,'Mc Lyon','Rome',0.15),
(5005,'paul Adam','Paris',0.15),
(5006,'Lauson Hen','San jones',0.15);

SELECT * FROM salesmans;
SELECT name, commission FROM salesmans;
SELECT name, city FROM salesmans WHERE city = 'Paris';