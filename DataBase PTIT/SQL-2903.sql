select
  a.Title,
  count(distinct e.ExhibitionID) as exhibitions_count
from Artworks a 
join Exhibitions e 
on a.ArtworkID = e.ArtworkID 
group by a.Title
having exhibitions_count >= 2
order by exhibitions_count desc;