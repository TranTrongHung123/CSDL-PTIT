with cte as (
  select e.EmpID
  from EMPLOYEE e 
  join SALEORDER s 
  on e.EmpID = s.EmpID
  where Status = 'COMPLETED'
  group by e.EmpID
  having sum(s.TotalAmount) > 50000
)
update EMPLOYEE
set Salary = 1.1 * Salary
where EmpID in (select * from cte);