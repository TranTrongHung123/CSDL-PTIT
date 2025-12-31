select
  p.category,
  count(distinct p.product_id) as distinct_products
from time t 
join sales s 
on t.time_id = s.time_id 
join products p 
on s.product_id = p.product_id 
where t.sale_date between '2025-07-01'
and '2025-09-30'
group by p.category
having distinct_products >= 2
order by distinct_products desc;