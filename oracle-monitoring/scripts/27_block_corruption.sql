-- 27_block_corruption.sql
-- Check for any known block corruptions detected by RMAN
-- No rows = healthy (no corruption found)

SELECT file#,
       block#,
       blocks,
       corruption_change#,
       corruption_type
  FROM v$database_block_corruption
ORDER BY file#, block#;
