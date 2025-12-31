with cte1 as (
  select distinct CustID
  from SaleOrder
  where Status = 'CANCELLED'
)
select 
  c.CustID, 
  c.CustomerName,
  sum(s.TotalAmount) as TotalSpent
from SaleOrder s 
join Customer c 
on s.CustID = c.CustID
where s.CustID not in (select * from cte1)
group by c.CustID, c.CustomerName
having sum(case when year(s.OrderDate) = 2024 then s.TotalAmount else 0 end) >= 1000