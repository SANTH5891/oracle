-- 24_archivelog_dest_usage.sql
-- Check archive log destination status and any errors
-- Returns no rows if database is in NOARCHIVELOG mode (normal)

SELECT dest_id,
       dest_name,
       status,
       target,
       archiver,
       schedule,
       error
  FROM v$archive_dest
 WHERE status != 'INACTIVE'
   AND destination IS NOT NULL
ORDER BY dest_id;  
