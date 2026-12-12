use school_db;
SELECT 
    phy.name AS physician_name,
    phy.position,
    pr.name AS procedure_name,
    u.date AS procedure_date,
    pat.name AS patient_name,
    t.certificationexpires
FROM
    undergoes u
        JOIN
    physician phy ON u.physician = phy.employeeid
        JOIN
    procedures pr ON u.procedures = pr.code
        JOIN
    patient pat ON u.patient = pat.ssn
        JOIN
    trained_in t ON u.physician = t.physician
        AND u.procedures = t.treatment
WHERE
    u.date > t.certificationexpires;