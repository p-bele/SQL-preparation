SELECT 
  app_id,
  ROUND(100.0*
    COUNT(*) FILTER (WHERE event_type='click')/
    NULLIF(COUNT(*) FILTER (WHERE event_type='impression'), 0)  --defensive programming with NULLIF, prevents division with zero
  ,2) AS CTR
FROM events
WHERE timestamp>='2022-01-01' AND timestamp<'2023-01-01'  --EXTRACT(YEAR FROM timestamp)=2022 
GROUP BY app_id;
