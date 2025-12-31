with cte as (
  select pa.OrderID
  from Payment pa
  join OrderItem o 
  on pa.OrderID = o.OrderID
  join Product p 
  on o.PID = p.PID
  group by pa.OrderID
  having sum(p.Price * o.Qty) >= 500
)
update Payment
set Status = 'PAID', PaidAt = '2025-01-01'
where OrderID in (select * from cte)