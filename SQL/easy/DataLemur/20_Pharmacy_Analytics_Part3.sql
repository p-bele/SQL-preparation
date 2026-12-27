--problem: Write a query to calculate the total drug sales for each manufacturer. Round the answer to the nearest million and report your results 
--in descending order of total sales. In case of any duplicates, sort them alphabetically by the manufacturer name. Since this data will be displayed 
--on a dashboard viewed by business stakeholders, please format your results as follows: "$36 million".

SELECT 
  manufacturer,
  CONCAT('$', ROUND(SUM(total_sales)/1000000), ' million') AS total  --divide by 1000000 to round to the nearest million (total sales is already a decimal, so we avoid integer div.)
-- '$' || ROUND(SUM(total_sales)/1000000) || ' million' AS total
FROM pharmacy_sales
GROUP BY manufacturer
ORDER BY SUM(total_sales) DESC, manufacturer ASC;
