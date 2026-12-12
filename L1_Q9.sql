use school_db;
create table items(
pro_id int primary key ,
pro_name varchar(30),
pro_price int,
pro_com int
);
INSERT INTO items (pro_id, pro_name, pro_price, pro_com ) VALUES
(101, 'Mother Board', 3200, 15),
(102, 'Key Board', 450, 16),
(103, 'ZIP drive', 250, 14),
(104, 'Speaker', 550, 16),
(105, 'Monitor', 5000, 11),
(106, 'DVD drive', 900, 12),
(107, 'CD drive', 800, 12),
(108, 'Printer', 2600, 13),
(109, 'Refill cartridge', 350, 13),
(110, 'Mouse', 250, 12);

select pro_name , pro_price from items where pro_price>=250 ORDER BY PRO_PRICE DESC, PRO_NAME ASC;

