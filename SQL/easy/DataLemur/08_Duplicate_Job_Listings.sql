WITH cte AS (
  SELECT 
    DISTINCT company_id
  FROM job_listings
  GROUP BY company_id, title, description
  HAVING COUNT(*)>1
)
SELECT 
  COUNT(*) AS duplicate_companies
FROM cte ;



-- SELECT 
--   COUNT(DISTINCT company_id) AS duplicate_companies
-- FROM (SELECT company_id FROM job_listings
--       GROUP BY company_id, title, description
--       HAVING COUNT(*)>1) AS duplicates
-- ;
              
