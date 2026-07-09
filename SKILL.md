---
name: oracle-ru-patching
description: Guided Oracle Release Update (RU) patching runbook for a 19c database/Grid home. Use when I ask to apply a quarterly patch, RU/RUR, PSU, run opatch/datapatch, or patch/update an Oracle database. High-risk and approval-gated.
---

# Oracle RU patching — guided runbook

## When to use
Use when I ask to apply an Oracle Release Update (RU/RUR), quarterly patch, or run
opatch / datapatch. This is RARE and HIGH RISK. Every step needs my explicit approval
before it runs.

## Ground rules
- Approval-gated. Show me each command, wait for my "yes", then run it. Never chain steps.
- Confirm host and ORACLE_HOME before anything.
- Non-prod FIRST. Do not start on production until I confirm the test run succeeded.
- If a step errors or output looks wrong, STOP and report. Do not "fix" it on your own.

## Confirm first
- Target host(s), ORACLE_HOME (and GRID_HOME if patching Grid Infrastructure)
- Patch number / RU version and the staged patch directory
- RAC (rolling) or single instance (downtime)
- Approved maintenance window and rollback deadline

## Phase 1 — Pre-checks (read-only)
1. Confirm environment: `echo $ORACLE_HOME $ORACLE_SID`, hostname,
   `srvctl status database -d <db>` (RAC).
2. Record current level: `$ORACLE_HOME/OPatch/opatch lspatches`
   and `$ORACLE_HOME/OPatch/opatch lsinventory`.
3. Verify OPatch version meets the patch README requirement; note it.
4. Check free space in ORACLE_HOME and the patch stage area (mcp-ssh: `df -h`).
5. Read the patch README; list its prerequisite/conflict steps back to me.

## Phase 2 — Backup / safety net (REQUIRED before any change)
1. Confirm a current RMAN backup exists, or take one (approval needed).
2. Back up the Oracle Home and central inventory per the README.
3. Conflict detection (no change yet):
   `opatch prereq CheckConflictAgainstOHWithDetail -ph <patch_dir>`
4. Confirm the rollback path with me before proceeding.

## Phase 3 — Apply (the actual change — approval per command)
1. Stop affected services per standard (listener/db/instance; or one node for RAC rolling).
2. Apply binary patch: `cd <patch_dir>` then `$ORACLE_HOME/OPatch/opatch apply`
   (for Grid use `opatchauto apply <patch_dir>` as root, per README).
3. Restart the database/instance and listener.

## Phase 4 — datapatch (load SQL changes into the DB)
1. Open the database and all PDBs.
2. Run: `$ORACLE_HOME/OPatch/datapatch -verbose`
3. Confirm it completed without errors.

## Phase 5 — Validation
1. `opatch lspatches` — confirm the new RU is listed.
2. `SELECT patch_id, action, status FROM dba_registry_sqlpatch ORDER BY action_time;`
3. `SELECT comp_name, version, status FROM dba_registry;` — all VALID.
4. Recompile invalids if needed (approval): `@?/rdbms/admin/utlrp.sql`
5. Run the oracle-monitoring skill to confirm the database is healthy.
6. Confirm application connectivity with me.

## Rollback (only if validation fails and I approve)
- `opatch rollback -id <patch_id>`, then `datapatch -verbose` again, then re-validate.
- If in doubt, restore from the Phase 2 backup.

## After
- Summarize: old level, new level, warnings, time taken.
- Remind me to update the change ticket / documentation.
