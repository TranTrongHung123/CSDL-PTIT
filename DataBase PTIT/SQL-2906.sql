with cte as (
  select * from mobile_subscribers
  union all
  select * from broadband_subscribers
)
select 
  name, 
  sum(subscription_fee) as total_fee
from cte 
where date between '2025-01-01' and '2025-03-31'
group by name
order by sum(subscription_fee) desc
limit 3;