select max(Horsepower) as horsepower
from Vehicle_Releases vr 
join Vehicle_Types vt 
on vr.Vehicle_Type_Id = vt.Id 
where vt.Name = 'Sedan'
and year(vr.Release_Date) >= 2020