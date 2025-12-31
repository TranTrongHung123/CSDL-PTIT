SELECT SUM(c.weight) AS `SUM(weight)`
FROM cargo_operations c
JOIN ports p
ON c.port_id = p.id
WHERE c.company = 'Orion Lines'
AND p.name = 'Port of Hong Kong';