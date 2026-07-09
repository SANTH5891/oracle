-- 18_redo_log_status.sql | READ-ONLY | redo log groups and members
SET PAGESIZE 200 LINESIZE 220 FEEDBACK OFF
COLUMN member FORMAT A70
PROMPT === Redo log groups ===
SELECT group# AS grp, ROUND(bytes/1048576) AS size_mb, members,
       status, archived, TO_CHAR(first_time,'YYYY-MM-DD HH24:MI') AS first_time
FROM v$log ORDER BY group#;
PROMPT === Redo log members ===
SELECT group# AS grp, status, type, member FROM v$logfile ORDER BY group#;
SET FEEDBACK ON
