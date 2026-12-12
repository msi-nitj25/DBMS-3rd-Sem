use school_db;
SELECT 
    phy.name AS physician_name,
    pr.name AS procedure_name,
    u.date,
    pat.name AS patient_name
FROM
    undergoes u
        JOIN
    physician phy ON u.physician = phy.employeeid
        JOIN
    procedures pr ON u.procedures = pr.code
        JOIN
    patient pat ON u.patient = pat.ssn
WHERE
    NOT EXISTS( SELECT 
            1
        FROM
            trained_in t
        WHERE
            t.physician = u.physician
                AND t.treatment = u.procedures);