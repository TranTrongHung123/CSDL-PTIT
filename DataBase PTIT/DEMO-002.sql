select s.OrderID, c.CustomerName
from CUSTOMER c 
join SALEORDER s 
on c.CustID = s.CustID
order by OrderID;