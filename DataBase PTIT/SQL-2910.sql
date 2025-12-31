with cte as (
  select category, avg(tickets_sold) as avg
  from events
  where category in ('music', 'theater')
  group by category
)
select e.name, e.category, e.tickets_sold
from events e 
join cte c 
on e.category = c.category
where e.tickets_sold > c.avg
order by tickets_sold desc;