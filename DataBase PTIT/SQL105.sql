select
  t.username,
  t.dept,
  t.number,
  c.title
from Teaches t 
join Class c
on t.dept = c.dept 
and t.number = c.number 
order by t.username
limit 2;