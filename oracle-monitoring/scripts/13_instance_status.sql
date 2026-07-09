-- 13_instance_status.sql | READ-ONLY | instance + database status, uptime
SET PAGESIZE 200 LINESIZE 200 FEEDBACK OFF
COLUMN instance_name FORMAT A16
COLUMN host_name FORMAT A30
COLUMN db_name FORMAT A12
PROMPT === Instance and database status ===
SELECT i.instance_name, i.host_name, i.version, i.status,
       TO_CHAR(i.startup_time,'YYYY-MM-DD HH24:MI') AS startup,
       ROUND(SYSDATE - i.startup_time,2) AS up_days,
       d.name AS db_name, d.open_mode, d.log_mode
FROM v$instance i CROSS JOIN v$database d;
SET FEEDBACK ON
