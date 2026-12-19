; spool-tools.g - PanelDue spool storage
; Tells the PanelDue which spool is on each tool, for the FIL. MANAGEMENT page. One line per tool:
;   SPL:T|tool|number|weight|used|colour|material      (number 0 = no spool)
M98 P"0:/sys/spools/spool-lock.g"
var n = 0
while iterations < #tools
  if tools[iterations] != null
    set global.splNum = 0
    if fileexists("0:/sys/spools/tool" ^ iterations ^ ".g")
      M98 P{"0:/sys/spools/tool" ^ iterations ^ ".g"}
    set var.n = global.splNum
    if var.n > 0 && fileexists("0:/sys/spools/" ^ var.n ^ ".g")
      set global.splCol = -1
      M98 P{"0:/sys/spools/" ^ var.n ^ ".g"}
      echo "SPL:T|" ^ iterations ^ "|" ^ var.n ^ "|" ^ global.splW ^ "|" ^ floor(global.splU + 0.5) ^ "|" ^ global.splCol ^ "|" ^ global.splMat
    else
      echo "SPL:T|" ^ iterations ^ "|0|0|0|-1|"
set global.splLock = false
