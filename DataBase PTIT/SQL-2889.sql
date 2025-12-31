select
  p.product_name,
  sum(s.quantity) as total_qty
from products p 
join sales s 
on p.product_id = s.product_id 
join time t 
on s.time_id = t.time_id 
where p.vegan = true
and p.category = 'Hair Care'
and year(t.sale_date) = 2025
group by p.product_name
order by total_qty desc;