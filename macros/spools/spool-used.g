; spool-used.g [F1] - PanelDue spool storage
; Adds the filament a print used to the spools on the tools. Call it at the end of a print:
;   stop.g:    M98 P"0:/sys/spools/spool-used.g" F1     (the whole job was printed)
;   cancel.g:  M98 P"0:/sys/spools/spool-used.g"        (only the part printed so far)
; The amount comes from the slicer's filament usage per extruder (job.file.filament), the same numbers the JOB
; tiles show. A tool's first extruder is matched with the same position in that list.
M98 P"0:/sys/spools/spool-init.g"
if job.file.fileName == null || #job.file.filament == 0
  M99
var frac = 1.0
if !exists(param.F) || param.F != 1
  if job.file.size == null || job.file.size == 0 || job.filePosition == null
    M99
  set var.frac = min(1.0, job.filePosition / job.file.size)
var n = 0
var e = 0
while iterations < #tools
  if tools[iterations] != null && #tools[iterations].extruders > 0 && fileexists("0:/sys/spools/tool" ^ iterations ^ ".g")
    set global.splNum = 0
    M98 P{"0:/sys/spools/tool" ^ iterations ^ ".g"}
    set var.n = global.splNum
    set var.e = tools[iterations].extruders[0]
    if var.n > 0 && var.e < #job.file.filament && fileexists("0:/sys/spools/" ^ var.n ^ ".g")
      set global.splDia = 1.75
      M98 P{"0:/sys/spools/" ^ var.n ^ ".g"}
      set global.splU = global.splU + job.file.filament[var.e] * var.frac * pi * global.splDia * global.splDia / 4000 * global.splDen
      M98 P"0:/sys/spools/spool-write.g" S{var.n}
