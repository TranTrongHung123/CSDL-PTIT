select
    o.OrderID, 
    c.CustomerName,
    count(distinct o.PID) as TotalLines
from OrderItem o 
join SaleOrder s 
on o.OrderID = s.OrderID
join Customer c 
on s.CustID = c.CustID
group by o.OrderID, c.CustomerName
having count(distinct o.PID) >= 2