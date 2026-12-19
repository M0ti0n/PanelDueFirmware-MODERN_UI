; spool-add.g L<tool> E<mm> - PanelDue spool storage
; Adds filament to the spool on a tool: E in mm of filament, negative = it went back onto the spool.
; Put it in your own macros after an extrusion that uses filament up, e.g. a purge in load.g or tpost#.g:
;   G1 E50 F300
;   M98 P"0:/sys/spools/spool-add.g" L{state.currentTool} E50
; The PanelDue's EXTRUDE page calls it too, outside prints. Does nothing if the tool has no spool.
M98 P"0:/sys/spools/spool-lock.g"
var t = floor(param.L)
var n = 0
if var.t >= 0 && fileexists("0:/sys/spools/tool" ^ var.t ^ ".g")
  set global.splNum = 0
  M98 P{"0:/sys/spools/tool" ^ var.t ^ ".g"}
  set var.n = global.splNum
if var.n > 0 && fileexists("0:/sys/spools/" ^ var.n ^ ".g")
  set global.splDia = 1.75
  M98 P{"0:/sys/spools/" ^ var.n ^ ".g"}
  set global.splU = max(0, global.splU + param.E * pi * global.splDia * global.splDia / 4000 * global.splDen)
  M98 P"0:/sys/spools/spool-write.g" S{var.n}
set global.splLock = false
