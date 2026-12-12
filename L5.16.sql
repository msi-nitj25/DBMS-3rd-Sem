use school_db;
SELECT 
    pat.name, r.blockcode, r.blockfloor, r.roomnumber
FROM
    stay s
        JOIN
    patient pat ON s.patient = pat.ssn
        JOIN
    room r ON s.room = r.roomnumber;