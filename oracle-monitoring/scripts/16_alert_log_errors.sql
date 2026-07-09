-- 16_alert_log_errors.sql | READ-ONLY | recent ORA- errors from alert log (v$diag_alert_ext)
SET PAGESIZE 200 LINESIZE 220 FEEDBACK OFF
COLUMN message FORMAT A100
PROMPT === Recent alert-log errors (last 24h) ===
SELECT * FROM (
  SELECT TO_CHAR(originating_timestamp,'YYYY-MM-DD HH24:MI:SS') AS ts,
         message_level AS lvl, SUBSTR(message_text,1,100) AS message
  FROM v$diag_alert_ext
  WHERE originating_timestamp > SYSDATE-1
    AND (message_text LIKE 'ORA-%' OR message_level <= 2)
  ORDER BY originating_timestamp DESC)
WHERE ROWNUM <= 40;
SET FEEDBACK ON
