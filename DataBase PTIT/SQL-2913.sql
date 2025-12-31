select
  ini.initiative_name,
  count(distinct imp.student_id) as students_impacted 
from initiatives ini 
join impact imp 
on ini.initiative_id = imp.initiative_id 
where year(initiative_date) = 2024
group by ini.initiative_name
having students_impacted >= 2 
order by students_impacted desc;