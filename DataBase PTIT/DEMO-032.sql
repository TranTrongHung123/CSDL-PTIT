with cte1 as (
  select c.CustID, c.City, sum(p.Amount) as Sum_Amount
  from Customer c 
  join SaleOrder s 
  on c.CustID = s.CustID
  join Payment p 
  on s.OrderID = p.OrderID
  where p.Status = 'PAID'
  group by c.CustID, c.City
),
cte2 as (
  select
    CustID,
    City,
    DENSE_RANK() OVER(PARTITION BY City ORDER BY Sum_Amount DESC) as rk
  from cte1
),
cte3 as (
  select CustID
  from cte2
  where rk = 1
)
update Customer
set Tier = 'TOP_CITY'
where CustID in (select CustID from cte3);