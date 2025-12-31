select
  i.company_id,
  sum(i.amount) as total_amount_energy,
  avg(e.environment + e.social + e.governance) as total_esg
from impact_investments i 
join esg_factors e 
on i.company_id = e.company_id 
where i.sector like '%Energy%'
group by i.company_id 
having sum(i.amount) > 10000000 
and avg(e.environment + e.social + e.governance) > 7.5
order by sum(i.amount) desc;