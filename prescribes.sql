use school_db;
drop table if exists prescribes ;

CREATE TABLE prescribes (
    physician INT NOT NULL,
    patient INT NOT NULL,
    medication INT NOT NULL,
    date TIMESTAMP NOT NULL,
    appointment INT,
    dose VARCHAR(50) NOT NULL,
    PRIMARY KEY (physician, patient, medication, date),
    FOREIGN KEY (physician) REFERENCES physician(employeeid),
    FOREIGN KEY (patient) REFERENCES patient(ssn),
    FOREIGN KEY (medication) REFERENCES medication(code)
);

INSERT INTO prescribes (physician, patient, medication, date, appointment, dose) VALUES
(1, 100000001, 1, '2008-04-24 10:47:00', 13216584, '5'),
(9, 100000004, 2, '2008-04-27 10:53:00', NULL, '10'),
(9, 100000004, 2, '2008-04-30 16:53:00', 86213939, '5');