WITH cte AS (
  SELECT
    COUNT(q.employee_id) AS bucket
  FROM employees e LEFT JOIN queries q
    ON e.employee_id=q.employee_id
    AND EXTRACT(QUARTER FROM q.query_starttime)=3
  GROUP BY e.employee_id
)
SELECT 
  bucket, 
  COUNT(*) AS employee_count 
FROM cte
GROUP BY bucket
ORDER BY bucket ;
