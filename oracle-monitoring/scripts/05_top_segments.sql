-- 05_top_segments.sql | READ-ONLY | 25 largest segments
SET PAGESIZE 200 LINESIZE 200 FEEDBACK OFF
COLUMN owner FORMAT A20
COLUMN segment_name FORMAT A30
COLUMN tablespace FORMAT A24
PROMPT === 25 largest segments ===
SELECT * FROM (
  SELECT owner, segment_name, segment_type,
         ROUND(bytes/1048576,1) AS size_mb, tablespace_name AS tablespace
  FROM dba_segments ORDER BY bytes DESC)
WHERE ROWNUM <= 25;
SET FEEDBACK ON
