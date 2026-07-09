-- 11_long_operations.sql | READ-ONLY | long running operations in progress
SET PAGESIZE 200 LINESIZE 220 FEEDBACK OFF
COLUMN username FORMAT A18
COLUMN opname FORMAT A28
COLUMN target FORMAT A30
COLUMN message FORMAT A50
PROMPT === Long-running operations (in progress) ===
SELECT sid, serial# AS serial, username, opname, target,
       ROUND(sofar/GREATEST(totalwork,1)*100,1) AS pct_done,
       time_remaining AS sec_left
FROM v$session_longops
WHERE sofar < totalwork OR time_remaining > 0
ORDER BY start_time DESC;
SET FEEDBACK ON
