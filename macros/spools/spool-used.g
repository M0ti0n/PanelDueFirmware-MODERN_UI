; spool-used.g - PanelDue spool storage
; Adds the filament a print fed through each tool's extruder to the spool on that tool. Call it at the end of
; both stop.g (finished print) and cancel.g (cancelled print):
;   M98 P"0:/sys/spools/spool-used.g"
; It uses RRF's own count of what went through each extruder drive since the print started
; (move.extruders[].rawPosition, retractions taken off), times the current flow factor (M221). RRF does not
; count extrusion done by macros (tool changes, purges, filament loads): add spool-add.g lines to those macros.
M98 P"0:/sys/spools/spool-init.g"
var e = 0
while iterations < #tools
  if tools[iterations] != null && #tools[iterations].extruders > 0
    set var.e = tools[iterations].extruders[0]
    if var.e < #move.extruders && move.extruders[var.e].rawPosition > 0
      M98 P"0:/sys/spools/spool-add.g" L{iterations} E{move.extruders[var.e].rawPosition * move.extruders[var.e].factor}
