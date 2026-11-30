# Startup profile and autologin, 2026-11-10

Previously CFG was read before BIOS/connection detection on every launch,
including a resumed healthy session. A=NO then entered manual login at startup,
and an unauthenticated control connection could send credentials regardless of A.

Startup now probes the actual FTP login after BIOS/baud setup. A healthy login
keeps the live settings and directory cache. Otherwise, load_cfg_startup in
bank 6 reads and atomically applies the existing validated Default=1 profile,
restores IX and refreshes settings. Missing/invalid CFG leaves saved values.
Every execution at the application entry repeats this decision and rereads the
file if disconnected. Error recovery remains a separate path and never reloads
CFG over runtime edits. The existing active-session host policy is unchanged.

A=YES connects automatically (or authenticates a live unauthenticated socket).
A=NO waits in the main loop, without opening manual input, sending credentials
or waiting for AP association. L and SS+L remain available explicitly. CIPMUX
setup moved into the common connection routine so explicit connection after
A=NO still initializes multiplexed mode before opening the control socket.

Growth against the pre-task working tree with BIOS 2.1: +14 B fixed RAM,
+15 B bank 6 for each DOS. The preceding BIOS 2.1 integration is preserved.
Free before #BFE0: BSD 6169 B, ESX 6054 B; bank 6 used: 4354/3356 B.

Both assemblies: zero errors/warnings. 59 regression runs, 1,162,197 checks,
zero failures. startup_cfg.test.js contributes 703 checks per DOS: logged-in,
statuses 2/3/4/5, both A states, valid/missing/invalid/no-default CFG, repeated
execution with changed file contents, cache/IX/mapping restoration, recovery
without CFG reload and explicit connection setup/failure. Filesystem, modem
and UI endpoints are modeled; assembled parser and startup flow execute.
Historical BIOS-only equality against HEAD is now an explicit --bios-only mode;
the default test still checks actual BIOS21 bytes, tape checksums and layout.
Full results: startup-cfg-regression-results.json.

Hardware test is pending (checkpoint item 9). The original eight hardware test
groups are still pending. No commit/push or FTP deployment in this step.

Follow-up: the user reported unchanged default Host on hardware, then confirmed
loading Sarah from local FTP. That FTP still held the November 5 build. Both
TAPs were backed up and replaced with the November 10 project builds, with
matching SHA256 verified. The BS-DOS startup test was additionally extended
through the real file/header/body/next-parameters routines, using the project
CFG and modeled DOS services (717 checks pass). No further production change
was made for this report. Reloading the new TAP on hardware is still pending.

The user then reproduced the issue with the correct 29129-byte build and
confirmed G can read the profiles. A previously uncovered path was found:
get_status_ftp can unwind through orphaned-socket recovery, bypassing its
caller startup_connection and logging in before CFG is read. Startup now arms
startup_cfg_pending at every entry, healthy authenticated sessions dismiss it,
and bank 6 consumes it once. Recovery consumes the pending profile after
cleanup and before login; A=NO completes cleanup without reconnecting. Runtime
recovery with no pending startup keeps its live settings and skips bank mapping.

The new tests execute that stack unwind for startup/runtime and both A states.
59 runs now pass 1,162,411 checks; startup tests contribute BSD817/ESX803.
Total startup change vs the pre-task BIOS21 tree: +44 B below #C000 (43 B
main plus one byte in the paging reserve), +24 B bank 6. Free before #BFE0
is BSD6140/ESX6025; bank 6 used is 4363/3365. Updated local FTP files are
SARA_LOADER.tap 29138 B and SARA_ESX_LOADER.tap 28140 B, with backups and
matching SHA256. Hardware root cause is not conclusively established without
a captured modem state; the corrected build still needs retesting.
