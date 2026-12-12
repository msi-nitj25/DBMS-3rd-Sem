use school_db;
DROP TABLE IF EXISTS patient;


CREATE TABLE patient (
    ssn INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    address VARCHAR(255) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    insuranceid INT NOT NULL,
    pcp INT,
    FOREIGN KEY (pcp) REFERENCES physician(employeeid)
);

INSERT INTO patient (ssn, name, address, phone, insuranceid, pcp) VALUES
(100000001, 'John Smith', '37 Snafu Drive', '555-0256', 68476213, 1),
(100000002, 'Grace Ritchie', '101 Omgbbq Street', '555-0512', 36546321, 2),
(100000003, 'Random J. Patient', '1100 Foobaz Avenue', '555-1204', 65465421, 2),
(100000004, 'Dennis Doe', '42 Foobar Lane', '555-2048', 68421879, 3);