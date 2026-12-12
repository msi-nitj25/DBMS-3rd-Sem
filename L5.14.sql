use school_db;
SELECT DISTINCT phy.name
FROM undergoes u
JOIN physician phy ON u.physician = phy.employeeid
WHERE NOT EXISTS (
    SELECT 1 
    FROM trained_in t 
    WHERE t.physician = u.physician AND t.treatment = u.procedures
);