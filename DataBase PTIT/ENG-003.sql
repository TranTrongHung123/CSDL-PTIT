select *
from Customer
where CustomerID % 2 = 0
and City = 'London';