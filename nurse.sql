use schood_db;
drop table if exists nurse;


CREATE TABLE nurse (
    employeeid INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    position VARCHAR(100) NOT NULL,
    registered BOOLEAN NOT NULL,
    ssn INT NOT NULL
);

INSERT INTO nurse (employeeid, name, position, registered, ssn) VALUES
(101, 'Carla Espinosa', 'Head Nurse', TRUE, 111111110),
(102, 'Laverne Roberts', 'Nurse', TRUE, 222222220),
(103, 'Paul Flowers', 'Nurse', FALSE, 333333330);