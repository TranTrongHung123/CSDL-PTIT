with cte as (
 select 
 territory, 
 num_beds as total_hospital_beds, 
 0 as total_clinic_beds
 from hospitals 
 union all 
 select 
 territory, 
 0 as total_hospital_beds, 
 num_beds as total_clinic_beds
 from clinics 
)
select
 territory,
 sum(total_hospital_beds) as total_hospital_beds,
 sum(total_clinic_beds) as total_clinic_beds,
 sum(total_hospital_beds) + sum(total_clinic_beds) as total_beds
from cte
group by cte.territory
order by total_beds desc;