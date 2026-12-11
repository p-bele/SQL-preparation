SELECT 
  app_id,
  ROUND(100.0*
    COUNT(*) FILTER (WHERE event_type='click')/
    NULLIF(COUNT(*) FILTER (WHERE event_type='impression'), 0)  --defensive programming with NULLIF, prevents division with zero
  ,2) AS CTR
FROM events
WHERE timestamp>='2022-01-01' AND timestamp<'2023-01-01'  --EXTRACT(YEAR FROM timestamp)=2022 
GROUP BY app_id;


-- SELECT 
--   app_id,
--   ROUND(100.0*
--   SUM(CASE WHEN event_type='click' THEN 1 ELSE 0 END)/        --COUNT(CASE WHEN event_type = 'click' THEN 1 END)
--   NULLIF(SUM(CASE WHEN event_type='impression' THEN 1 ELSE 0 END), 0)
--   , 2) AS CTR
--   FROM events
--   WHERE timestamp>='2022-01-01' AND timestamp<'2023-01-01'
--   GROUP BY app_id;
