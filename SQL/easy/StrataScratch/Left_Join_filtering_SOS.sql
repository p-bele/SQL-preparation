--Where to Put Filters when Left Joining (ON vs. WHERE clause)
--  Right Table --> ON clause --> if you put it accidentaly in the where clause, it silently deletes unmatched rows and turns Left to an Inner join.
--  Left Table --> WHERE clause --> Putting it in ON does not remove unwanted left-table rows; it keeps them and just fills their right-table columns with NULL

SELECT 
  s.store_name,
  COUNT(sa.sale_id) AS electronics_sales_count,
  COALESCE(SUM(sa.amount), 0) AS total_electronics_revenue
FROM stores s
LEFT JOIN sales sa
  ON s.store_id = sa.store_id
  AND sa.category = 'Electronics' -- Right-table filter in ON
WHERE s.region = 'Attica'        -- Left-table filter in WHERE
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
