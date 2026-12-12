use school_db;
DROP TABLE IF EXISTS Cols;
CREATE TABLE Cols (
col1 int,
col2 int,
col3 int
);
INSERT INTO Cols (col1,col2,col3) VALUES
(1,2,3),
(25,38,29);

SELECT * FROM Cols;
