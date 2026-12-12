create or replace view grade_counts as
select grade, COUNT(*) as customer_count 
from customer 
group by grade;

select* from grade_counts;