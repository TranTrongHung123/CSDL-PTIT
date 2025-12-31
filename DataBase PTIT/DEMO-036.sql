with cte1 as (
  select s.CustID
  from Payment p 
  join SaleOrder s 
  on p.OrderID = s.OrderID
  where year(s.OrderDate) = 2023
  and p.Status = 'PAID'
  group by s.CustID
  having sum(p.Amount) >= 500
),
cte2 as (
  select s.CustID
  from Payment p 
  join SaleOrder s 
  on p.OrderID = s.OrderID
  where year(s.OrderDate) = 2024
  and p.Status = 'PAID'
  group by s.CustID
  having sum(p.Amount) >= 500
)
select CustID, CustomerName
from Customer
where CustID in (select * from cte1)
and CustID in (select * from cte2)