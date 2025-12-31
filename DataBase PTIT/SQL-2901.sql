select r.title, count(*) as gene_count
from research r 
join gene g 
on r.id = g.research_id 
group by r.title
order by count(*) desc, r.title asc
limit 3;