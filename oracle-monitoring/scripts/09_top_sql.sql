-- 09_top_sql.sql | READ-ONLY | top 20 SQL by elapsed time (v$sql, no Tuning Pack)
SET PAGESIZE 200 LINESIZE 220 FEEDBACK OFF
COLUMN sql_text FORMAT A62
PROMPT === Top 20 SQL by total elapsed time ===
SELECT * FROM (
  SELECT sql_id,
         ROUND(elapsed_time/1e6,1) AS elapsed_s,
         executions AS execs,
         ROUND(elapsed_time/1e6/GREATEST(executions,1),3) AS s_per_exec,
         buffer_gets, disk_reads,
         SUBSTR(sql_text,1,60) AS sql_text
  FROM v$sql
  WHERE executions > 0
  ORDER BY elapsed_time DESC)
WHERE ROWNUM <= 20;
SET FEEDBACK ON
