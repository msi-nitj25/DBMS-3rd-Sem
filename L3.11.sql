select salesman.* ,customernew.cust_name as customer

from salesman 
left join customernew on customernew.salesman_id=salesman.salesman_id
ORDER BY salesman.salesman_id ASC;