select 
  ini.community_type, 
  count(DISTINCT imp.student_id) as students_impacted
from initiatives ini 
join impact imp 
on ini.initiative_id = imp.initiative_id 
where initiative_date between '2025-01-01'
and '2025-03-31'
group by ini.community_type
order by students_impacted desc;