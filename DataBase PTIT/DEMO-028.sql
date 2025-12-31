select sy.SID, sr.SName
from Supply sy 
join Supplier sr 
on sy.SID = sr.SID
join Product p 
on sy.PID = p.PID
join Category c 
on p.CatID = c.CatID
group by sy.SID, sr.SName
having sum(case when c.CatName = 'Electronics' then 1 else 0 end) >= 2