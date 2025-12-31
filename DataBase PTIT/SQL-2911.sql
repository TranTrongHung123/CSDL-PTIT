with cte as (
  select * from ai_budget_usa
  union all
  select * from ai_budget_uk
  union all
  select * from ai_budget_japan
)
select
  country,
  sum(budget) as total_budget 
from cte 
where year >= 2019
group by country 
order by total_budget desc;