SELECT
  card_name,
  MAX(issued_amount)-MIN(issued_amount) AS biggest_difference
FROM monthly_cards_issued
GROUP BY card_name
ORDER BY biggest_difference DESC;
