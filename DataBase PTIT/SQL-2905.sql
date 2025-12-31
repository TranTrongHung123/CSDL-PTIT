with cte as (
  select 'mobile' as service_type, sum(subscription_fee) as total_revenue
  from mobile_subscribers
  where month(date) = 3 and year(date) = 2025
  union all 
  select 'broadband' as service_type, sum(subscription_fee) as total_revenue
  from broadband_subscribers
  where month(date) = 3 and year(date) = 2025
)
select *
from cte 
order by total_revenue desc;