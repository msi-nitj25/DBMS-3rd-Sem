use schood_db;
drop table if exists medication;


CREATE TABLE medication (
    code INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    brand VARCHAR(100) NOT NULL,
    description VARCHAR(255) NOT NULL
);

INSERT INTO medication (code, name, brand, description) VALUES
(1, 'Procrastin-X', 'X', 'N/A'),
(2, 'Foo Labas', 'Thesisin', 'N/A'),
(3, 'Awakin', 'Bar Laboratories', 'N/A'),
(4, 'Crescavitin', 'Baz Industries', 'N/A'),
(5, 'Melioraurin', 'Snafu Pharmaceuticals', 'N/A');