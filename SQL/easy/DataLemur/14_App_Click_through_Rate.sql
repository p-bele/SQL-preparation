SELECT 
  app_id,
  ROUND(100.0*
    COUNT(*) FILTER (WHERE event_type='click')/
    NULLIF(COUNT(*) FILTER (WHERE event_type='impression'), 0)
  ,2) AS CTR
FROM events
WHERE timestamp>='2022-01-01' AND timestamp<'2023-01-01'
GROUP BY app_id;
