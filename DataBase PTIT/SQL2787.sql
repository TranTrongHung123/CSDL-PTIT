with cte as (
  select donor_id
  from donors
  where year(donation_date) = 2022
  group by donor_id
  having count(*) > 1
)
select count(DISTINCT donor_id) as 'COUNT(DISTINCT donor_id)'
from cte;