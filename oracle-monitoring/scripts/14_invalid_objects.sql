-- 14_invalid_objects.sql | READ-ONLY | invalid objects by owner/type
SET PAGESIZE 200 LINESIZE 160 FEEDBACK OFF
COLUMN owner FORMAT A24
PROMPT === Invalid objects (empty = all valid) ===
SELECT owner, object_type, COUNT(*) AS invalid_count
FROM dba_objects WHERE status='INVALID'
GROUP BY owner, object_type ORDER BY invalid_count DESC;
SET FEEDBACK ON
