-- 30_datafile_io_stats.sql
-- Per-datafile I/O statistics: reads, writes, avg read time
-- Helps identify hot datafiles and I/O bottlenecks

SELECT df.file#,
       df.name AS datafile,
       fs.phyrds                              AS physical_reads,
       fs.phywrts                             AS physical_writes,
       fs.phyblkrd                            AS blocks_read,
       fs.phyblkwrt                           AS blocks_written,
       CASE
         WHEN fs.phyrds > 0
           THEN ROUND(fs.readtim / fs.phyrds * 10, 2)
         ELSE 0
       END                                    AS avg_read_ms,
       CASE
         WHEN fs.phywrts > 0
           THEN ROUND(fs.writetim / fs.phywrts * 10, 2)
         ELSE 0
       END                                    AS avg_write_ms
  FROM v$filestat fs
  JOIN v$datafile df ON fs.file# = df.file#
ORDER BY fs.phyrds + fs.phywrts DESC;
