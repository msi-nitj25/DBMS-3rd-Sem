use school_db;
SELECT 
    pat.name, m.name AS medication_name
FROM
    patient pat
        LEFT JOIN
    appointment a ON pat.ssn = a.patient
        JOIN
    prescribes pr ON pat.ssn = pr.patient
        JOIN
    medication m ON pr.medication = m.code
WHERE
    a.appointmentid IS NULL;