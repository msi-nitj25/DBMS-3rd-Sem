select count(distinct prescribes.patient) as patient_count 
from prescribes where prescribes.appointment is not null