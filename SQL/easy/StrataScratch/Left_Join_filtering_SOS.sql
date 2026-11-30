SELECT 
  s.store_name,
  COUNT(sa.sale_id) AS electronics_sales_count,
  COALESCE(SUM(sa.amount), 0) AS total_electronics_revenue
FROM stores s
LEFT JOIN sales sa
  ON s.store_id = sa.store_id
  AND sa.category = 'Electronics'
WHERE s.region = 'Attica'
GROUP BY s.store_id, s.store_name
ORDER BY total_electronics_revenue DESC;


-- Mental Model: Filtering the right table inside the ON clause is logically identical to pre-filtering the right table in a CTE before joining.
/*
WITH electronics_sales AS (
  SELECT *
  FROM sales
  WHERE category = 'Electronics'
)
SELECT 
  s.store_name,
  COUNT(es.sale_id) AS electronics_sales_count,
  COALESCE(SUM(es.amount), 0) AS total_electronics_revenue
FROM stores s
LEFT JOIN electronics_sales es 
  ON s.store_id = es.store_id
WHERE s.region = 'Attica'
GROUP BY s.store_id, s.store_name
ORDER BY total_electronics_revenue DESC;
*/
