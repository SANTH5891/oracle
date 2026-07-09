-- 08_blocking_sessions.sql | READ-ONLY | blocker -> waiter lock tree
SET PAGESIZE 200 LINESIZE 200 FEEDBACK OFF
COLUMN blocker_user FORMAT A20
COLUMN waiter_user FORMAT A20
COLUMN event FORMAT A30
PROMPT === Blocking sessions (empty = no blocking) ===
SELECT s.blocking_session AS blocker_sid, bs.username AS blocker_user,
       s.sid AS waiter_sid, s.username AS waiter_user,
       s.seconds_in_wait AS wait_sec, s.event, s.sql_id
FROM v$session s
LEFT JOIN v$session bs ON s.blocking_session = bs.sid
WHERE s.blocking_session IS NOT NULL
ORDER BY s.seconds_in_wait DESC;
SET FEEDBACK ON
