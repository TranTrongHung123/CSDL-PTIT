delete from ORDER_ITEM 
where ProductID in (
 select p.ProductID
 from PRODUCT p 
 join CATEGORY c 
 on p.CategoryID = c.CategoryID
 where p.Discontinued = 1
 or c.CategoryName = 'Obsolete'
)