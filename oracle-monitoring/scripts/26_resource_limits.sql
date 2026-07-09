-- 26_resource_limits.sql
-- Check resource limits (processes, sessions, enqueue locks, etc.)
-- Flags any resource where current utilization >= 80% of max

SELECT resource_name,
       current_utilization,
       max_utilization,
       initial_allocation,
       limit_value,
       CASE
         WHEN limit_value != ' UNLIMITED'
              AND limit_value != '0'
              AND current_utilization / TO_NUMBER(limit_value) >= 0.9
           THEN 'CRITICAL'
         WHEN limit_value != ' UNLIMITED'
              AND limit_value != '0'
              AND current_utilization / TO_NUMBER(limit_value) >= 0.8
           THEN 'WARNING'
         ELSE 'OK'
       END AS status
  FROM v$resource_limit
 WHERE limit_value != ' UNLIMITED'
   AND limit_value != '0'
   AND current_utilization > 0
ORDER BY current_utilization / TO_NUMBER(limit_value) DESC;
