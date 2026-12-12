
USE school_db;
CREATE TABLE student (
    ID INT PRIMARY KEY,
    name VARCHAR(50),
    department VARCHAR(50),
    age INT,
    grade ENUM('a', 'b', 'c', 'd', 'e')
);
INSERT INTO student VALUES
(1, 'Aman', 'CSE', 20, 'a'),
(2, 'Rahul', 'IT', 21, 'b'),
(3, 'Priya', 'CSE', 19, 'a'),
(4, 'Neha', 'ECE', 22, 'c'),
(5, 'Vikas', 'IT', 20, 'b');



DELIMITER //
CREATE PROCEDURE insert_student(
    IN id INT,
    IN name VARCHAR(50),
    IN department VARCHAR(50),
    IN age INT,
    IN grade CHAR(1)
)
BEGIN
    INSERT INTO student
    VALUES (
        id, name, department,
        age, grade
    );
END //


CREATE PROCEDURE get_student_by_id(
    IN id INT
)
BEGIN
    SELECT *
    FROM student
    WHERE ID = id;
END //


CREATE PROCEDURE update_student(
    IN id INT,
    IN name VARCHAR(50),
    IN department VARCHAR(50),
    IN age INT,
    IN grade CHAR(1)
)
BEGIN
    UPDATE student
    SET name = name,
        department = department,
        age = age,
        grade = grade
    WHERE ID = id;
END //


CREATE PROCEDURE delete_student(
    IN id INT
)
BEGIN
    DELETE FROM student
    WHERE ID = id;
END //


CREATE PROCEDURE get_students_by_age_range(
    IN min_age INT,
    IN max_age INT
)
BEGIN
    SELECT *
    FROM student
    WHERE age BETWEEN min_age AND max_age;
END //
DELIMITER ;



CALL get_student_by_id(1);
CALL update_student(
    2, 'Rahul Kumar', 'CSE', 22, 'a'
);
INSERT INTO student VALUES
(6, 'Arjun', 'ME', 23, 'c'),
(7, 'Pooja', 'ECE', 21, 'b');


CALL delete_student(4);
CALL get_students_by_age_range(19, 22);
CALL insert_student(8, 'Karan', 'CSE', 21, 'a');
CALL insert_student(9, 'Simran', 'IT', 20, 'b');
CALL get_student_by_id(8);
CALL update_student(
    3, 'Priya Sharma', 'IT', 20, 'b'
);
CALL delete_student(6);
CALL get_students_by_age_range(20, 23);
