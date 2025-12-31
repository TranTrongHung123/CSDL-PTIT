select
  material,
  avg(recycling_rate) as avg_rate
from recycling_rates
where year = 2018
or year = 2019
group by material
order by avg(recycling_rate) desc 
limit 1;