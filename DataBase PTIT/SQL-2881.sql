select
  i.project,
  i.location,
  i.amount,
  (e.environment + e.social + e.governance) / 3 as avg_esg
from esg_factors e 
join impact_investments i 
on e.company_id = i.company_id 
where i.sector = 'Renewable Energy'
and (e.environment + e.social + e.governance) / 3 >= 2.7
and i.amount >= 5000000
order by i.amount desc;