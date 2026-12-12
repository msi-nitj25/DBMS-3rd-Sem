use school_db;
create table Nobel_Prize(
year  int  ,
subject varchar(30),
winner varchar (50),
country varchar (20)
);

insert into Nobel_Prize (year,subject,winner,country) values
(1970, 'Physics', 'Hannes Alfven', 'Sweden'),
(1970, 'Physics', 'Louis Neel', 'France'),
(1970, 'Chemistry', 'Luis Federico Leloir', 'France'),
(1970, 'Physiology', 'Ulf von Euler', 'Sweden'),
(1970, 'Physiology', 'Bernard Katz', 'Germany'),
(1970, 'Literature', 'Aleksandr Solzhenitsyn', 'Russia'),
(1970, 'Economics', 'Paul Samuelson', 'USA'),
(1970, 'Physiology', 'Julius Axelrod', 'USA'),
(1971, 'Physics', 'Dennis Gabor', 'Hungary');

select  * from Nobel_Prize where year=1970;
select * from Nobel_Prize where year between 1965 and 1975;
