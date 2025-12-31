select
  p.product_name,
  sum(s.quantity) as total_qty
from products p 
join sales s 
on p.product_id = s.product_id 
join time t 
on s.time_id = t.time_id 
where t.sale_date >= ((select max(sale_date) from time) - interval 29 day)
and t.sale_date <= (select max(sale_date) from time)
group by p.product_name
order by sum(s.quantity) desc
limit 3;