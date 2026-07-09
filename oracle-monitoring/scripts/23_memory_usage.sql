-- 23_memory_usage.sql | READ-ONLY | SGA and PGA memory (no advisor / no pack)
SET PAGESIZE 200 LINESIZE 160 FEEDBACK OFF
COLUMN name FORMAT A36
PROMPT === SGA components (MB) ===
SELECT name, ROUND(bytes/1048576,1) AS mb FROM v$sgainfo ORDER BY name;
PROMPT === PGA summary (MB) ===
SELECT name, ROUND(value/1048576,2) AS mb FROM v$pgastat
WHERE name IN ('total PGA allocated','total PGA inuse','maximum PGA allocated');
SET FEEDBACK ON
