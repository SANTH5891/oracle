-- 02_temp_tablespace_usage.sql | READ-ONLY | temp tablespace usage
SET PAGESIZE 200 LINESIZE 200 FEEDBACK OFF
COLUMN tablespace FORMAT A30
PROMPT === Temp tablespace usage ===
SELECT tablespace_name AS tablespace,
       ROUND(tablespace_size/1048576) AS alloc_mb,
       ROUND(allocated_space/1048576) AS used_mb,
       ROUND(free_space/1048576)      AS free_mb,
       ROUND((allocated_space/tablespace_size)*100,1) AS used_pct
FROM dba_temp_free_space ORDER BY used_pct DESC;
SET FEEDBACK ON
