use school_db;
SELECT DISTINCT
    n.name
FROM
    nurse n
        JOIN
    on_call oc ON n.employeeid = oc.nurse
        JOIN
    room r ON oc.blockfloor = r.blockfloor
        AND oc.blockcode = r.blockcode
WHERE
    r.roomnumber = 122; 