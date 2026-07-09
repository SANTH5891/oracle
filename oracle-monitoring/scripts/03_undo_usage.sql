-- 03_undo_usage.sql | READ-ONLY | undo space by status
SET PAGESIZE 200 LINESIZE 200 FEEDBACK OFF
COLUMN tablespace FORMAT A30
PROMPT === Undo usage by status (ACTIVE = still needed) ===
SELECT tablespace_name AS tablespace, status,
       ROUND(SUM(bytes)/1048576,1) AS mb, COUNT(*) AS extents
FROM dba_undo_extents
GROUP BY tablespace_name, status ORDER BY tablespace_name, status;
SET FEEDBACK ON
