-- 04_datafiles_autoextend.sql | READ-ONLY | datafiles, autoextend, headroom
SET PAGESIZE 200 LINESIZE 220 FEEDBACK OFF
COLUMN tablespace FORMAT A28
COLUMN file_name  FORMAT A70
PROMPT === Datafiles: current vs max size, autoextend ===
SELECT tablespace_name AS tablespace, file_id,
       autoextensible AS autoext,
       ROUND(bytes/1048576) AS cur_mb,
       ROUND(DECODE(autoextensible,'YES',maxbytes,bytes)/1048576) AS max_mb,
       file_name
FROM dba_data_files ORDER BY tablespace_name, file_id;
SET FEEDBACK ON
