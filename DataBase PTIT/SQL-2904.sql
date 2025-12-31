select
  a1.Title as Title1,
  a2.Title as Title2,
  count(*) as co_exhibit_count
from Exhibitions e1 
join Exhibitions e2 
on e1.ExhibitionID = e2.ExhibitionID 
and e1.ArtworkID < e2.ArtworkID
join Artworks a1 
on e1.ArtworkID = a1.ArtworkID 
join Artworks a2
on e2.ArtworkID = a2.ArtworkID 
group by a1.Title, a2.Title
having co_exhibit_count >= 1
order by co_exhibit_count desc, Title1, Title2;