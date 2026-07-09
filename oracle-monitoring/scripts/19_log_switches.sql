-- 19_log_switches.sql | READ-ONLY | redo log switches per hour, last 24h
SET PAGESIZE 200 LINESIZE 140 FEEDBACK OFF
PROMPT === Log switches per hour (last 24h) ===
SELECT TO_CHAR(first_time,'YYYY-MM-DD HH24') AS hour, COUNT(*) AS switches
FROM v$log_history
WHERE first_time > SYSDATE-1
GROUP BY TO_CHAR(first_time,'YYYY-MM-DD HH24')
ORDER BY hour;
SET FEEDBACK ON
