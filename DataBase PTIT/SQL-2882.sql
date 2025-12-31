select
  i.location,
  sum(amount) as total_amount
from esg_factors e 
join impact_investments i 
on e.company_id = i.company_id 
where e.environment > 2
and e.social > 2
and e.governance > 2
group by i.location 
having sum(amount) >= 10000000
order by sum(amount) desc;