use school_db;
drop table if exists procedures ;

CREATE TABLE procedures (
    code INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    cost DECIMAL(10,2) NOT NULL
);

INSERT INTO procedures (code, name, cost) VALUES
(1, 'Reverse Rhinopodoplasty', 1500.00),
(2, 'Obtuse Pyloric Recombobulation', 3750.00),
(3, 'Folded Demiophtalmectomy', 14500.00),
(4, 'Complete Walletectomy', 10000.00),
(5, 'Obfuscated Dermogastrotomy', 4899.00),
(6, 'Reversible Pancreomyoplasty', 5600.00),
(7, 'Follicular Demiectomy', 25.00);