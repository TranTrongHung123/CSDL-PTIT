select
  territory,
  round(100 * count(case when has_helipad = true then 1 end) / count(distinct id), 2) as helipad_rate
from hospitals 
group by territory 
having count(distinct id) >= 1
order by helipad_rate desc;