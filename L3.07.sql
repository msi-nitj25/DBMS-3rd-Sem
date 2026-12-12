select 
customernew.cust_name as customer ,
salesman.name as salesman

from customernew
left join salesman on customernew.salesman_id=salesman.salesman_id
order by customer,customer_id Asc;

