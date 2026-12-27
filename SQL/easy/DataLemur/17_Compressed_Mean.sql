WITH cte AS (  
  SELECT 
    SUM(item_count*order_occurrences) AS total_items,
    SUM(order_occurrences) AS total_orders
  FROM items_per_order
)
SELECT 
  ROUND(total_items::NUMERIC/total_orders, 1) AS avg_items_orders
FROM cte 
  
