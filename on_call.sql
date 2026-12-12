use school_db;
drop table if exists on_call;


CREATE TABLE on_call (
    nurse INT NOT NULL,
    blockfloor INT NOT NULL,
    blockcode INT NOT NULL,
    oncallstart TIMESTAMP NOT NULL,
    oncallend TIMESTAMP NOT NULL,
    PRIMARY KEY (nurse, blockfloor, blockcode, oncallstart, oncallend),
    FOREIGN KEY (nurse) REFERENCES nurse(employeeid)
);

INSERT INTO on_call (nurse, blockfloor, blockcode, oncallstart, oncallend) VALUES
(101, 1, 1, '2008-11-04 11:00:00', '2008-11-04 19:00:00'),
(101, 1, 2, '2008-11-04 11:00:00', '2008-11-04 19:00:00'),
(102, 1, 3, '2008-11-04 11:00:00', '2008-11-04 19:00:00'),
(103, 1, 1, '2008-11-04 19:00:00', '2008-11-05 03:00:00'),
(103, 1, 2, '2008-11-04 19:00:00', '2008-11-05 03:00:00'),
(103, 1, 3, '2008-11-04 19:00:00', '2008-11-05 03:00:00');