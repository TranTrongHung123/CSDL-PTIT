select si.student_id, si.name 
from student_info si 
join student_disability_accommodations sd 
on si.student_id = sd.student_id 
group by si.student_id, si.name 
having count(distinct sd.department) > 1;