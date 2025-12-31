select r17.material 
from recycling_rates r17
join recycling_rates r18
on r17.material = r18.material
and r18.year = 2018
join recycling_rates r19
on r17.material = r19.material
and r19.year = 2019
where r17.year = 2017
and r17.recycling_rate < r18.recycling_rate
and r18.recycling_rate < r19.recycling_rate 
order by r17.material 