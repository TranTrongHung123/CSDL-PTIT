SELECT company_name
FROM companies
GROUP BY company_name
HAVING COUNT(*) >= 2