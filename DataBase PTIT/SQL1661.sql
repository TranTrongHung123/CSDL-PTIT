SELECT athlete_id
FROM Participants
GROUP BY athlete_id
HAVING COUNT(*) > 50