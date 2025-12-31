SELECT size
FROM customers_us_mx
WHERE country = 'USA'
INTERSECT 
SELECT size
FROM customers_us_mx
WHERE country = 'Mexico'