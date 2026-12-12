SELECT 
    pat.name AS patient_name,
    phy.name AS physician_name,
    m.name AS medication_name
FROM
    appointment a
        JOIN
    patient pat ON a.patient = pat.ssn
        JOIN
    physician phy ON a.physician = phy.employeeid
        LEFT JOIN
    prescribes pr ON a.patient = pr.patient
        LEFT JOIN
    medication m ON pr.medication = m.code
WHERE
    a.examinationroom IS NOT NULL;