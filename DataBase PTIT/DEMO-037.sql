select
  s.OrderID,
  c.CustomerName,
  s.OrderDate,
  s.TotalAmount
from Customer c 
join SaleOrder s 
on c.CustID = s.CustID
order by s.OrderID asc;