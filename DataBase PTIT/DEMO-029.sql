with cte as (
  select distinct CustID
  from SaleOrder
  where year(OrderDate) = 2024
  and TotalAmount >= 500
)
select
    c.CustID,
    c.CustomerName,
    sum(s.TotalAmount) as TotalSpent
from SaleOrder s 
join Customer c 
on s.CustID = c.CustID
where c.CustID in (select * from cte)
group by c.CustID, c.CustomerName
having sum(s.TotalAmount) >= 1000