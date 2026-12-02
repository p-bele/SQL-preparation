SELECT 
  EXTRACT(MONTH FROM submit_date) AS mth,
  product_id,
  ROUND(AVG(stars), 2) AS avg_rating
FROM reviews
GROUP BY 
  EXTRACT(MONTH FROM submit_date), 
  product_id
ORDER BY mth, product_id;

/*
WITH cte AS (
  SELECT 
    EXTRACT(MONTH FROM submit_date) AS mth,
    product_id,
    stars
  FROM reviews
)
SELECT 
  mth,
  product_id,
  ROUND(AVG(stars), 2) AS avg_stars
FROM cte
GROUP BY mth, product_id
ORDER BY mth, product_id;
*/
