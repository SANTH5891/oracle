-- 28_tablespace_growth.sql
-- Tablespace growth estimate based on current used vs max size
-- Shows how full each tablespace is and remaining headroom in GB
-- For trend data without AWR, compare this output over multiple days

SELECT ts.tablespace_name,
       ROUND(ts.used_mb / 1024, 2)          AS used_gb,
       ROUND(ts.max_mb / 1024, 2)           AS max_gb,
       ROUND((ts.used_mb / ts.max_mb) * 100, 1) AS pct_used,
       ROUND((ts.max_mb - ts.used_mb) / 1024, 2) AS free_gb,
       CASE
         WHEN (ts.used_mb / ts.max_mb) * 100 >= 90 THEN 'CRITICAL'
         WHEN (ts.used_mb / ts.max_mb) * 100 >= 85 THEN 'WARNING'
         ELSE 'OK'
       END AS status
  FROM (
    SELECT tablespace_name,
           SUM(bytes) / 1048576 AS used_mb,
           SUM(CASE
                 WHEN autoextensible = 'YES' THEN maxbytes
                 ELSE bytes
               END) / 1048576 AS max_mb
      FROM dba_data_files
     GROUP BY tablespace_name
  ) ts
ORDER BY pct_used DESC;
