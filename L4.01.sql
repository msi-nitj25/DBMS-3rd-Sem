create or replace view newyork_salesman as
select* 
from salesman
where salesman_city='New York';

SELECT * FROM newyork_salesman;
