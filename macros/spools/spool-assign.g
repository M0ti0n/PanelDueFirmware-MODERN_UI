; spool-assign.g S<number, 0 = none> L<tool> - PanelDue spool storage
; Puts a spool on a tool (or clears the tool with S0). Only a label: no tool change, no load or unload.
; A spool can be on one tool only, so it is taken off any other tool first. Answers SPL:A|0|number|tool.
M98 P"0:/sys/spools/spool-lock.g"
var n = floor(param.S)
var t = floor(param.L)
if var.n > 0
  while iterations < #tools
    if iterations != var.t && fileexists("0:/sys/spools/tool" ^ iterations ^ ".g")
      set global.splNum = 0
      M98 P{"0:/sys/spools/tool" ^ iterations ^ ".g"}
      if global.splNum == var.n
        echo >{"0:/sys/spools/tool" ^ iterations ^ ".g"} "set global.splNum = 0"
if var.t >= 0
  echo >{"0:/sys/spools/tool" ^ var.t ^ ".g"} "set global.splNum = " ^ var.n
echo "SPL:A|0|" ^ var.n ^ "|" ^ var.t
set global.splLock = false
