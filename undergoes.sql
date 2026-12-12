use school_db;
drop table if exists undergoes;

CREATE TABLE undergoes (
    patient INT NOT NULL,
    procedures INT NOT NULL,
    stay INT NOT NULL,
    date TIMESTAMP NOT NULL,
    physician INT NOT NULL,
    assistingnurse INT,
    PRIMARY KEY (patient, procedures, stay, date),
    FOREIGN KEY (patient) REFERENCES patient(ssn),
    FOREIGN KEY (procedures) REFERENCES procedures(code),
    FOREIGN KEY (stay) REFERENCES stay(stayid),
    FOREIGN KEY (physician) REFERENCES physician(employeeid),
    FOREIGN KEY (assistingnurse) REFERENCES nurse(employeeid)
);

INSERT INTO undergoes (patient, procedures, stay, date, physician, assistingnurse) VALUES
(100000001, 6, 3215, '2008-05-02 00:00:00', 3, 101),
(100000001, 2, 3215, '2008-05-03 00:00:00', 7, 101),
(100000004, 1, 3217, '2008-05-07 00:00:00', 3, 102),
(100000004, 5, 3217, '2008-05-09 00:00:00', 6, NULL),
(100000001, 7, 3217, '2008-05-10 00:00:00', 7, 101),
(100000004, 4, 3217, '2008-05-13 00:00:00', 3, 103);