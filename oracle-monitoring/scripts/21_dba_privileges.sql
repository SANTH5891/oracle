-- 21_dba_privileges.sql | READ-ONLY | who holds DBA / SYSDBA
SET PAGESIZE 200 LINESIZE 160 FEEDBACK OFF
COLUMN grantee FORMAT A30
COLUMN username FORMAT A30
PROMPT === Users granted the DBA role ===
SELECT grantee, granted_role, admin_option
FROM dba_role_privs WHERE granted_role='DBA' ORDER BY grantee;
PROMPT === SYSDBA / SYSOPER (password file) ===
SELECT username, sysdba, sysoper FROM v$pwfile_users ORDER BY username;
SET FEEDBACK ON
