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
