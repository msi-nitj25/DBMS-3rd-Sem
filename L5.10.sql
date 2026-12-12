SELECT DISTINCT p.name AS patient_name, ph.name AS primary_care_physician
FROM patient p
JOIN prescribes pr ON p.ssn = pr.patient
JOIN physician ph ON p.pcp = ph.employeeid
WHERE pr.physician = p.pcp;