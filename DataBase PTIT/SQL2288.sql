select s.country
from SupplyChainViolations s 
join Products p 
on s.country = p.country 
join ProductTransparency pt 
on p.product_id = pt.product_id 
group by s.country
having sum(s.num_violations) >= 1
and count(case when pt.recycled_materials = true then 1 end) >= 1