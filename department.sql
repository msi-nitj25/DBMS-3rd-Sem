use school_db;
DROP TABLE IF EXISTS department;

CREATE TABLE department (
    departmentid INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    head INT
);

INSERT INTO department (departmentid, name, head) VALUES
(1, 'General Medicine', 4),
(2, 'Surgery', 7),
(3, 'Psychiatry', 9);