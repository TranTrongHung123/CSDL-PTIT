with cte as (
  select s.OrderID
  from SALEORDER s 
  join PAYMENT p 
  on s.OrderID = p.OrderID
  -- where p.Status = 'PAID'
  group by s.OrderID
  having sum(p.Status = 'PAID') >= 1
)
update SALEORDER
set Status = 'PAID'
where OrderID in (select * from cte)