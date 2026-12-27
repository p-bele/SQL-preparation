SELECT 
  manufacturer,
  COUNT(*) AS number_of_losses,
  SUM(cogs-total_sales) AS total_losses
FROM pharmacy_sales
WHERE total_sales<cogs
GROUP BY manufacturer
ORDER BY total_losses DESC;
