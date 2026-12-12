SELECT DISTINCT p.name AS patient_name, ph.name AS primary_care_physician
FROM patient p
JOIN undergoes u ON p.ssn = u.patient
JOIN procedures pr ON u.procedures = pr.code
JOIN physician ph ON p.pcp = ph.employeeid
WHERE pr.cost > 5000.00;