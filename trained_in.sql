use school_db;
drop table if exists trained_in;

CREATE TABLE trained_in (
    physician INT NOT NULL,
    treatment INT NOT NULL,
    certificationdate DATE NOT NULL,
    certificationexpires DATE NOT NULL,
    PRIMARY KEY (physician, treatment),
    FOREIGN KEY (physician) REFERENCES physician(employeeid),
    FOREIGN KEY (treatment) REFERENCES procedures(code)
);

INSERT INTO trained_in (physician, treatment, certificationdate, certificationexpires) VALUES
(3, 1, '2008-01-01', '2008-12-31'),
(3, 2, '2008-01-01', '2008-12-31'),
(3, 5, '2008-01-01', '2008-12-31'),
(3, 6, '2008-01-01', '2008-12-31'),
(3, 7, '2008-01-01', '2008-12-31'),
(6, 2, '2008-01-01', '2008-12-31'),
(6, 5, '2007-01-01', '2007-12-31'),
(6, 6, '2008-01-01', '2008-12-31'),
(7, 1, '2008-01-01', '2008-12-31');