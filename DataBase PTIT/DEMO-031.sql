insert into VipCustomer (CustID, CustomerName, City, TotalSpent2024)
select
    c.CustID,
    c.CustomerName,
    c.City,
    sum(TotalAmount) as TotalSpent2024
from Customer c  
join SaleOrder s 
on c.CustID = s.CustID
where year(s.OrderDate) = 2024
group by c.CustID, c.CustomerName, c.City
having sum(TotalAmount) >= 2000;