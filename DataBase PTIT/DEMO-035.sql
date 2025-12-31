with cte as (
  select *
  from OnlineOrder
  union all
  select *
  from StoreOrder
)
select
  City,
  sum(Amount) as TotalRevenue
from cte
group by City
order by City asc;