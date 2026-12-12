select physician.name ,trained_in.treatment
from physician
join trained_in on
physician.employeeid=trained_in.physician