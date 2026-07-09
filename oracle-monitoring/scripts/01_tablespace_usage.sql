-- 01_tablespace_usage.sql  | READ-ONLY | permanent tablespace usage (% of max size)
SET PAGESIZE 200 LINESIZE 200 FEEDBACK OFF
COLUMN tablespace FORMAT A30
PROMPT === Permanent tablespace usage (% of max) ===
SELECT df.tablespace_name AS tablespace,
       ROUND(df.total_mb)                                  AS alloc_mb,
       ROUND(df.max_mb)                                    AS max_mb,
       ROUND(df.total_mb - NVL(fs.free_mb,0))              AS used_mb,
       ROUND(NVL(fs.free_mb,0))                            AS free_mb,
       ROUND(((df.total_mb - NVL(fs.free_mb,0))/df.max_mb)*100,1) AS used_pct_max
FROM   (SELECT tablespace_name,
               SUM(bytes)/1048576 AS total_mb,
               SUM(GREATEST(bytes,DECODE(autoextensible,'YES',maxbytes,bytes)))/1048576 AS max_mb
          FROM dba_data_files GROUP BY tablespace_name) df
       LEFT JOIN (SELECT tablespace_name, SUM(bytes)/1048576 AS free_mb
                    FROM dba_free_space GROUP BY tablespace_name) fs
         ON df.tablespace_name = fs.tablespace_name
ORDER BY used_pct_max DESC;
SET FEEDBACK ON
