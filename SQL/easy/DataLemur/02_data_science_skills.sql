SELECT 
  candidate_id
FROM candidates
WHERE skill IN ('Python', 'Tableau', 'PostgreSQL')
GROUP BY candidate_id
HAVING COUNT(DISTINCT skill)=3
ORDER BY candidate_id

/*
SELECT 
    candidate_id
FROM candidates
GROUP BY candidate_id
HAVING 
    COUNT(*) FILTER (WHERE skill = 'Python') > 0      -- SUM(CASE WHEN skill='Python' THEN 1 ELSE 0 END)>0
    AND COUNT(*) FILTER (WHERE skill = 'Tableau') > 0
    AND COUNT(*) FILTER (WHERE skill = 'PostgreSQL') > 0
ORDER BY candidate_id;
*/
