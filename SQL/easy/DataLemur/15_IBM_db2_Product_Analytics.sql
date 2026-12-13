/*
Problem: Employee Queries Histogram (DataLemur)
Description: Generate a histogram showing the number of unique queries run by each employee 
during Q3 (July–September). Employees with 0 queries in Q3 must be included in the results.
Output the query count (bucket) and the number of employees in each bucket, sorted by bucket.
*/

-- Step 1: Count Q3 queries per employee (including those with 0 queries)
WITH cte AS (
  SELECT 
    COUNT(q.employee_id) AS bucket   -- Counts non-NULL employee IDs so employees with no matches get 0
  FROM employees e 
  LEFT JOIN queries q 
    ON e.employee_id = q.employee_id 
    AND EXTRACT(QUARTER FROM q.query_starttime) = 3 -- Filter in ON clause to preserve all employees from the left table
  GROUP BY e.employee_id
)
-- Step 2: Group by query count to build the final frequency distribution
SELECT 
  bucket,
  COUNT(*) AS frequency
FROM cte
GROUP BY bucket
ORDER BY bucket ASC;
