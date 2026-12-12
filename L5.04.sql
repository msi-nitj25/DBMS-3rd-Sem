select room.roomnumber,room.blockcode , room.blockfloor
from room 
where room.roomnumber in (212,101)