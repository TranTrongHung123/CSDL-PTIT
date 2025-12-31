select
  c.CustomerName,
  round(sum(case when p.Status = 'PAID' then s.Total else 0 end), 2) as PaidTotal
from CUSTOMER c 
left join SALEORDER s 
on c.CustID = s.CustID
left join PAYMENT p 
on s.OrderID = p.OrderID
group by c.CustomerName
order by c.CustomerName