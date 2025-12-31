SELECT c.title
FROM Class c
JOIN Teaches t 
ON t.dept = c.dept 
AND t.number = c.number