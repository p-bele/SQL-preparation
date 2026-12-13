/*
Problem: Cards Issued Difference (DataLemur - JPMorgan Chase)
Description: Calculate the difference between the highest and lowest monthly 
issued card amounts for each credit card. Output the card name and the 
difference, sorted in descending order by the largest difference.
*/

SELECT
  card_name,
  MAX(issued_amount) - MIN(issued_amount) AS biggest_difference   -- Subtracts the lowest monthly issuance from the highest per card
FROM monthly_cards_issued
GROUP BY card_name      -- Aggregates all monthly records for each distinct credit card
ORDER BY biggest_difference DESC;    -- Sorts the results to show the cards with the widest gap first
