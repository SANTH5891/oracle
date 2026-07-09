-- 17_rman_backup_status.sql | READ-ONLY | RMAN backup jobs, last 7 days
SET PAGESIZE 200 LINESIZE 220 FEEDBACK OFF
COLUMN input_type FORMAT A18
COLUMN size FORMAT A12
PROMPT === RMAN backup jobs (last 7 days) ===
SELECT input_type, status,
       TO_CHAR(start_time,'YYYY-MM-DD HH24:MI') AS start_time,
       TO_CHAR(end_time,'YYYY-MM-DD HH24:MI')   AS end_time,
       ROUND(elapsed_seconds/60,1) AS elapsed_min,
       output_bytes_display AS size
FROM v$rman_backup_job_details
WHERE start_time > SYSDATE-7
ORDER BY start_time DESC;
SET FEEDBACK ON
