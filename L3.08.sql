select 
customernew.* ,
salesman.name 

from  customernew
left join salesman on salesman.salesman_id=customernew.salesman_id
where customernew.grade <300 
order by customernew.customer_id ASC;

