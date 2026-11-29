SELECT 
  sender_id,
  COUNT(*) AS number_of_messages
FROM messages
WHERE DATE_TRUNC('MONTH', sent_date)='2022-08-01'  --slower, deactivates the indexes
GROUP BY sender_id
ORDER BY number_of_messages DESC
LIMIT 2;

-- SELECT 
--   sender_id,
--   COUNT(*) AS number_of_messages
-- FROM messages
-- WHERE sent_date>='2022-08-01' AND sent_date<'2022-09-01' --faster, takes advantage of the indexes
-- GROUP BY sender_id
-- ORDER BY number_of_messages DESC
-- LIMIT 2;

-- SELECT 
--   sender_id,
--   COUNT(*) AS number_of_messages
-- FROM messages
-- WHERE TO_CHAR(sent_date, 'MM-YYYY')='08-2022'
-- GROUP BY sender_id
-- ORDER BY number_of_messages DESC
-- LIMIT 2;

-- SELECT 
--   sender_id,
--   COUNT(*) AS number_of_messages
-- FROM messages
-- WHERE EXTRACT(MONTH FROM sent_date)=8 
--   AND EXTRACT(YEAR FROM sent_date)=2022
-- GROUP BY sender_id
-- ORDER BY number_of_messages DESC
-- LIMIT 2;
