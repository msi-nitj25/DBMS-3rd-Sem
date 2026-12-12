use school_db;
create table dept (
    dept_id int primary key , 
    dept_name varchar(50),
    dept_location varchar(50)
);
insert into dept 
values 
(1,'HR','New York'),
(2,'IT','London'),
(3,'Finance','Paris'),
(14,'Marketing','Berlin');
