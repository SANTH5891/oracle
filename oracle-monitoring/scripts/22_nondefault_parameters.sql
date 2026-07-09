-- 22_nondefault_parameters.sql | READ-ONLY | init params changed from default
SET PAGESIZE 300 LINESIZE 200 FEEDBACK OFF
COLUMN name FORMAT A40
COLUMN value FORMAT A60
PROMPT === Non-default initialization parameters ===
SELECT name, value, isdefault
FROM v$parameter WHERE isdefault='FALSE' AND value IS NOT NULL
ORDER BY name;
SET FEEDBACK ON
