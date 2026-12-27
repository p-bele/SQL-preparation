WITH cte AS ( 
  SELECT 
    drug,
    total_sales-cogs AS total_profit,
    RANK() OVER(
      ORDER BY total_sales-cogs DESC) AS rank_profit
  FROM pharmacy_sales
)
SELECT 
  drug,
  total_profit
FROM cte
WHERE rank_profit<=3
ORDER BY total_profit DESC

--Assume that there are no ties in the profits.
-- SELECT 
--   drug,
--   total_sales-cogs AS total_profit
-- FROM pharmacy_sales
-- ORDER BY total_profit DESC
-- LIMIT 3
