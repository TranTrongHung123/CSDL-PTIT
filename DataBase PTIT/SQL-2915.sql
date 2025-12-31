select
    s.country,
    sum(case when pt.recycled_materials = true then 1 else 0 end) as recycled_products_count
from SupplyChainViolations s 
join Products p 
on s.country = p.country 
join ProductTransparency pt 
on p.product_id = pt.product_id
where s.num_violations >= 1
group by s.country
having recycled_products_count > 0
order by recycled_products_count desc, s.country asc;