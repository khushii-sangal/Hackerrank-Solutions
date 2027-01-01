/*
Enter your query here.
*/



WITH ChallengeCounts AS (
    SELECT 
        h.hacker_id, 
        h.name, 
        COUNT(c.challenge_id) AS challenges_created
    FROM Hackers h
    JOIN Challenges c ON h.hacker_id = c.hacker_id
    GROUP BY h.hacker_id, h.name
)
SELECT 
    hacker_id, 
    name, 
    challenges_created
FROM ChallengeCounts
WHERE challenges_created = (SELECT MAX(challenges_created) FROM ChallengeCounts)
   OR challenges_created IN (
       SELECT challenges_created 
       FROM ChallengeCounts 
       GROUP BY challenges_created 
       HAVING COUNT(*) = 1
   )
ORDER BY challenges_created DESC, hacker_id ASC;
