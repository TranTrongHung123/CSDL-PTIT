select
  h.name,
  (h.num_beds - o.beds_occupied) as empty_beds_count,
  (100.0 * o.beds_occupied / h.num_beds) as pct_occupied
from hospitals h 
join occupancy o 
on h.id = o.hospital_id 
where h.state = 'New York'
order by pct_occupied desc;