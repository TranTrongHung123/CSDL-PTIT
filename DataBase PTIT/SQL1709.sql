DELETE ts
FROM therapy_sessions_2023 AS ts
JOIN (
  SELECT MIN(t.session_date) AS first_2023
  FROM (SELECT * FROM therapy_sessions_2023) AS t
  WHERE t.patient_id = 5
    AND t.session_date >= '2023-01-01'
    AND t.session_date <  '2024-01-01'
) AS x
  ON ts.patient_id = 5
WHERE ts.session_date < x.first_2023;
