with cte as (
  select budget
  from ai_budget_usa
  where year between 2018 and 2020
  union all
  select budget
  from ai_budget_uk
  where year between 2018 and 2020
  union all
  select budget
  from ai_budget_japan
  where year between 2018 and 2020
)
select avg(budget) as num_budget
from cte