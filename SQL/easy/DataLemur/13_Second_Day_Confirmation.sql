SELECT 
  e.user_id
FROM emails e
WHERE EXISTS (SELECT 1 FROM texts t 
              WHERE e.email_id= t.email_id
              AND t.signup_action='Confirmed'
              AND t.action_date::DATE-e.signup_date::DATE=1)


-- SELECT 
--   e.user_id
-- FROM emails e INNER JOIN texts t
-- ON e.email_id= t.email_id
-- WHERE t.signup_action='Confirmed'
--   AND t.action_date::DATE-e.signup_date::DATE=1
-- GROUP BY e.user_id 

