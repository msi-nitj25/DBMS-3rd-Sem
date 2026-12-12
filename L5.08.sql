SELECT p.name 
FROM patient p
JOIN appointment a ON p.ssn = a.patient
JOIN nurse n ON a.prepNurse = n.employeeid
WHERE n.registered = TRUE 
  AND a.physician = p.pcp
GROUP BY p.ssn, p.name
HAVING COUNT(*) >= 2;