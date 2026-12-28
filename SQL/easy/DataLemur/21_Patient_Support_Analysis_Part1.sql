SELECT 
  COUNT(*) AS total
FROM (SELECT 
        COUNT(case_id) AS call_count
      FROM callers
      GROUP BY policy_holder_id
      ) AS cte 
WHERE call_count>=3

-- WITH cte AS (
--   SELECT 
--     COUNT(case_id) AS call_count
--   FROM callers
--   GROUP BY policy_holder_id
-- )
-- SELECT 
--   COUNT(*) AS call_count
-- FROM cte 
-- WHERE call_count>=3;
