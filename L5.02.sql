select p.name , d.name as department_name

from physician p
join department d on
      p.employeeid=d.head;