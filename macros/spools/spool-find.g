; spool-find.g S<number> - PanelDue spool storage
; Looks a spool up and answers the PanelDue with one line:
;   SPL:F|number|material|colour|weight|used|tool    found (tool -1 = not on a tool)
;   SPL:N|number                                     no spool with this number
M98 P"0:/sys/spools/spool-lock.g"
var n = floor(param.S)
if var.n < 1 || !fileexists("0:/sys/spools/" ^ var.n ^ ".g")
  echo "SPL:N|" ^ var.n
else
  set global.splCol = -1
  set global.splDia = 1.75
  M98 P{"0:/sys/spools/" ^ var.n ^ ".g"}
  ; which tool holds it (the toolN.g files only change global.splNum)
  var t = -1
  while iterations < #tools
    if fileexists("0:/sys/spools/tool" ^ iterations ^ ".g")
      set global.splNum = 0
      M98 P{"0:/sys/spools/tool" ^ iterations ^ ".g"}
      if global.splNum == var.n
        set var.t = iterations
  echo "SPL:F|" ^ var.n ^ "|" ^ global.splMat ^ "|" ^ global.splCol ^ "|" ^ global.splW ^ "|" ^ floor(global.splU + 0.5) ^ "|" ^ var.t
set global.splLock = false
