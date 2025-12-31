with cte as (
  select
    vt.Name as type_name,
    vr.Name as model_name,
    vr.Release_Date as release_date,
    row_number() over(partition by vt.Name order by vr.Release_Date desc) as rk
  from Vehicle_Types vt 
  join Vehicle_Releases vr 
  on vt.Id = vr.Vehicle_Type_Id 
)
select 
  type_name, 
  model_name, 
  release_date
from cte 
where rk = 1
order by type_name, model_name;