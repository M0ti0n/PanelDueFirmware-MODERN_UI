; spool-used.g - PanelDue spool storage
; Adds the filament a print fed through each tool's extruder to the spool on that tool. Call it at the end of
; stop.g (finished print), and of cancel.g if you have one (RRF runs cancel.g instead of stop.g on a cancel):
;   M98 P"0:/sys/spools/spool-used.g"
; It uses RRF's own count of what went through each extruder drive since the print started
; (move.extruders[].rawPosition, retractions taken off), times the current flow factor (M221). RRF does not
; count extrusion done by macros (tool changes, purges, filament loads): add spool-add.g lines to those macros.
M98 P"0:/sys/spools/spool-lock.g"
var e = 0
var n = 0
while iterations < #tools
  if tools[iterations] != null && #tools[iterations].extruders > 0 && fileexists("0:/sys/spools/tool" ^ iterations ^ ".g")
    set var.e = tools[iterations].extruders[0]
    set global.splNum = 0
    M98 P{"0:/sys/spools/tool" ^ iterations ^ ".g"}
    set var.n = global.splNum
    if var.n > 0 && var.e < #move.extruders && move.extruders[var.e].rawPosition > 0 && fileexists("0:/sys/spools/" ^ var.n ^ ".g")
      set global.splDia = 1.75
      M98 P{"0:/sys/spools/" ^ var.n ^ ".g"}
      set global.splU = global.splU + move.extruders[var.e].rawPosition * move.extruders[var.e].factor * pi * global.splDia * global.splDia / 4000 * global.splDen
      M98 P"0:/sys/spools/spool-write.g" S{var.n}
set global.splLock = false
