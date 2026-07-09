-- 07_active_sessions.sql | READ-ONLY | currently active user sessions
SET PAGESIZE 200 LINESIZE 220 FEEDBACK OFF
COLUMN username FORMAT A20
COLUMN machine FORMAT A24
COLUMN program FORMAT A24
COLUMN event FORMAT A30
PROMPT === Active user sessions ===
SELECT sid, serial# AS serial, username, status, machine, program,
       TO_CHAR(logon_time,'YYYY-MM-DD HH24:MI') AS logon, sql_id, event
FROM v$session
WHERE type='USER' AND status='ACTIVE' AND username IS NOT NULL
ORDER BY logon_time;
SET FEEDBACK ON
