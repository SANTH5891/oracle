-- 12_sessions_summary.sql | READ-ONLY | session counts by user/status
SET PAGESIZE 200 LINESIZE 160 FEEDBACK OFF
COLUMN username FORMAT A30
PROMPT === Session counts by user and status ===
SELECT NVL(username,'(background)') AS username, status, COUNT(*) AS sessions
FROM v$session GROUP BY username, status ORDER BY sessions DESC;
PROMPT === Total sessions vs processes limit ===
SELECT (SELECT COUNT(*) FROM v$session)  AS sessions,
       (SELECT COUNT(*) FROM v$process)  AS processes,
       (SELECT value FROM v$parameter WHERE name='processes') AS processes_limit
FROM dual;
SET FEEDBACK ON
