-- 15_failed_jobs.sql | READ-ONLY | failed scheduler jobs, last 7 days
SET PAGESIZE 200 LINESIZE 220 FEEDBACK OFF
COLUMN owner FORMAT A18
COLUMN job_name FORMAT A30
COLUMN info FORMAT A60
PROMPT === Failed scheduler jobs (last 7 days) ===
SELECT owner, job_name, status,
       TO_CHAR(log_date,'YYYY-MM-DD HH24:MI') AS run_time,
       error# AS err, SUBSTR(additional_info,1,60) AS info
FROM dba_scheduler_job_run_details
WHERE status='FAILED' AND log_date > SYSDATE-7
ORDER BY log_date DESC;
SET FEEDBACK ON
