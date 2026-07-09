-- 29_stuck_running_jobs.sql
-- Scheduler jobs currently running, sorted by elapsed time
-- Jobs running longer than 1 hour are flagged as potential issues

SELECT owner,
       job_name,
       session_id,
       running_instance,
       elapsed_time,
       cpu_used,
       CASE
         WHEN elapsed_time > INTERVAL '1' HOUR THEN 'LONG RUNNING'
         ELSE 'OK'
       END AS status
  FROM dba_scheduler_running_jobs
ORDER BY elapsed_time DESC;
