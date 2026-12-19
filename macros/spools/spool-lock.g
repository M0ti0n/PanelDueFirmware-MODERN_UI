; spool-lock.g - PanelDue spool storage
; The spool macros share globals, and RRF runs macros on different channels at the same time (a purge macro during
; a print, the PanelDue looking a spool up). So each spool macro takes this lock first and sets global.splLock back
; to false when it ends. A lock still held after 2 s is taken anyway (left behind by a macro that was aborted).
M98 P"0:/sys/spools/spool-init.g"
while global.splLock && iterations < 100
  G4 P20
set global.splLock = true
