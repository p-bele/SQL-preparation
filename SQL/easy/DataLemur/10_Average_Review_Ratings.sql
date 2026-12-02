SELECT 
  EXTRACT(MONTH FROM submit_date) AS mth,
  product_id,
  ROUND(AVG(stars), 2) AS avg_rating
FROM reviews
GROUP BY 
  EXTRACT(MONTH FROM submit_date),  -- GROUP BY 1, 2
  product_id 
ORDER BY mth, product_id;

--create a cte to form the mth column
/* 
WITH cte AS (    
  SELECT 
    EXTRACT(MONTH FROM submit_date) AS mth,
    product_id,
    stars
  FROM reviews
)
SELECT 
  mth,         -- have the column ready from the cte table
  product_id,
  ROUND(AVG(stars), 2) AS avg_stars
FROM cte
GROUP BY mth, product_id
ORDER BY mth, product_id;
*/
