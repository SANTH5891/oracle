-- 06_fra_usage.sql | READ-ONLY | Fast Recovery Area (no rows if FRA not configured)
SET PAGESIZE 200 LINESIZE 200 FEEDBACK OFF
PROMPT === FRA location and size ===
SELECT name AS fra_location,
       ROUND(space_limit/1048576)        AS limit_mb,
       ROUND(space_used/1048576)         AS used_mb,
       ROUND(space_reclaimable/1048576)  AS reclaimable_mb,
       ROUND(space_used/NULLIF(space_limit,0)*100,1) AS used_pct
FROM v$recovery_file_dest;
PROMPT === FRA usage by file type ===
SELECT file_type, percent_space_used AS pct_used,
       percent_space_reclaimable AS pct_reclaim, number_of_files AS files
FROM v$recovery_area_usage;
SET FEEDBACK ON
