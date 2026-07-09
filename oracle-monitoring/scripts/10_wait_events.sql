-- 10_wait_events.sql | READ-ONLY | top non-idle wait events since startup
SET PAGESIZE 200 LINESIZE 200 FEEDBACK OFF
COLUMN event FORMAT A40
COLUMN wait_class FORMAT A18
PROMPT === Top 20 non-idle wait events (cumulative) ===
SELECT * FROM (
  SELECT event, total_waits,
         ROUND(time_waited/100,1) AS time_waited_s, wait_class
  FROM v$system_event
  WHERE wait_class <> 'Idle'
  ORDER BY time_waited DESC)
WHERE ROWNUM <= 20;
SET FEEDBACK ON
