use school_db;

create table emp (
       emp_id int primary key,
       emp_name varchar(50),
       emp_dept varchar(50),
       emp_salary int
);

insert into emp
values
         (101,'Alice','HR',50000),
         (102,'Bob','IT',75000),
         (103,'Charlie','Finance',65000),
         (104,'David','IT',80000),
         (105,'Eva','Finance',55000),
         (106,'Frank','HR',60000),
         (107,'Grace','IT',72000);
         
create table dept (
    dept_id int , 
    dept_name varchar(50),
    dept_location varchar(50)
);
insert into dept 
values 
(1,'HR','New York'),
(2,'IT','London'),
(3,'Finance','Paris'),
(14,'Marketing','Berlin');

