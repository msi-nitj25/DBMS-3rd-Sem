SELECT DISTINCT
    pat.name AS patient_name, phy.name AS physician_name
FROM
    undergoes u
        JOIN
    patient pat ON u.patient = pat.ssn
        JOIN
    physician phy ON u.physician = phy.employeeid
WHERE
    u.assistingnurse IS NULL;