-- 20_account_status.sql | READ-ONLY | application account status & password expiry
SET PAGESIZE 200 LINESIZE 200 FEEDBACK OFF
COLUMN username FORMAT A24
COLUMN default_ts FORMAT A22
COLUMN profile FORMAT A20
PROMPT === Application accounts (non Oracle-maintained) ===
-- On 11g, replace WHERE with a manual exclusion list of SYS/SYSTEM/etc.
SELECT username, account_status,
       TO_CHAR(expiry_date,'YYYY-MM-DD') AS expiry,
       TO_CHAR(lock_date,'YYYY-MM-DD')   AS lock_date,
       default_tablespace AS default_ts, profile
FROM dba_users WHERE oracle_maintained='N'
ORDER BY account_status, username;
SET FEEDBACK ON
