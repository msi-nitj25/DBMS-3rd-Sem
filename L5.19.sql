SELECT DISTINCT
    pat.name AS patient_name,
    phy.name AS physician_name,
    m.name AS medication_name
FROM
    prescribes pr
        JOIN
    patient pat ON pr.patient = pat.ssn
        JOIN
    physician phy ON pr.physician = phy.employeeid
        JOIN
    medication m ON pr.medication = m.code;