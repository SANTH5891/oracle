-- 25_password_expiry_soon.sql
-- Accounts whose passwords expire within the next 30 days
-- Helps you act before lockouts happen

SELECT username,
       account_status,
       expiry_date,
       ROUND(expiry_date - SYSDATE) AS days_until_expiry,
       profile
  FROM dba_users
 WHERE expiry_date IS NOT NULL
   AND expiry_date BETWEEN SYSDATE AND SYSDATE + 30
   AND account_status NOT LIKE '%LOCKED%'
ORDER BY expiry_date;
