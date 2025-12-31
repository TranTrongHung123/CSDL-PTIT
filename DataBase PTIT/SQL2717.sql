select
  p.name as 'provider_name',
  sum(pg.power_generated) as 'total_power_generated'
from region as r 
join provider as p 
on r.id = p.region_id
join renewable_source as rs
on p.id = rs.provider_id
join power_generation as pg
on rs.id = pg.source_id
where rs.name = 'Wind'
and r.name = 'Midwest'
and pg.date between '2021-04-01' and '2021-06-30'
group by p.name
order by sum(pg.power_generated) desc
limit 3;