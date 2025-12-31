select
  s.country,
  round(100 * sum(case when pt.recycled_materials = true then 1 else 0 end) / count(*), 2) as recycle_rate
from SupplyChainViolations s 
join Products p 
on s.country = p.country 
join ProductTransparency pt 
on p.product_id = pt.product_id 
group by s.country 
having count(*) >= 2
order by recycle_rate desc, s.country asc;