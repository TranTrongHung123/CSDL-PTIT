DELETE FROM CustomerArchive
WHERE CustID IN (
 SELECT c.CustID
 FROM Customer c
 LEFT JOIN SaleOrder s
 ON s.CustID = c.CustID
 AND s.OrderDate < '2024-01-01'
 GROUP BY c.CustID
 HAVING COALESCE(SUM(s.TotalAmount), 0) < 500
)
AND CustID NOT IN (
 SELECT s2.CustID
 FROM SaleOrder s2
 WHERE s2.OrderDate >= '2024-01-01'
 AND s2.CustID IS NOT NULL
);