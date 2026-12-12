SELECT 
    pat.name AS patient_name,
    phy.name AS physician_name,
    n.name AS nurse_name,
    pr.name AS procedure_name,
    s.end_time AS date_of_release,
    r.roomnumber,
    r.blockfloor,
    r.blockcode
FROM
    undergoes u
        JOIN
    patient pat ON u.patient = pat.ssn
        JOIN
    physician phy ON u.physician = phy.employeeid
        LEFT JOIN
    nurse n ON u.assistingnurse = n.employeeid
        JOIN
    procedures pr ON u.procedures = pr.code
        JOIN
    stay s ON u.stay = s.stayid
        JOIN
    room r ON s.room = r.roomnumber;