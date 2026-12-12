CREATE TABLE Students (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    marks INT
);

INSERT INTO Students (id, name, marks) VALUES
(1, 'Rahul', 85),
(2, 'Priya', 92),
(3, 'Amit', 78);

-- View all students
SELECT * FROM Students;

-- Find students with marks greater than 80
SELECT name, marks FROM Students WHERE marks > 75;