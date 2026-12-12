use school_db;
drop table if exists room;


CREATE TABLE room (
    roomnumber INT PRIMARY KEY,
    roomtype VARCHAR(50) NOT NULL,
    blockfloor INT NOT NULL,
    blockcode INT NOT NULL,
    unavailable BOOLEAN NOT NULL
);

INSERT INTO room (roomnumber, roomtype, blockfloor, blockcode, unavailable) VALUES
(101, 'Single', 1, 1, FALSE),
(102, 'Single', 1, 1, FALSE),
(103, 'Single', 1, 1, FALSE),
(111, 'Single', 1, 2, FALSE),
(112, 'Single', 1, 2, TRUE),
(113, 'Single', 1, 2, FALSE),
(121, 'Single', 1, 3, FALSE),
(122, 'Single', 1, 3, FALSE),
(123, 'Single', 1, 3, FALSE);