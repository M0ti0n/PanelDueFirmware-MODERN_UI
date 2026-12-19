; spool-delete.g S<number> - PanelDue spool storage
; Deletes a spool and takes it off any tool. Answers SPL:D|number.
M98 P"0:/sys/spools/spool-lock.g"
var n = floor(param.S)
var f = "0:/sys/spools/" ^ var.n ^ ".g"
if var.n > 0 && fileexists(var.f)
  M30 {var.f}
while iterations < #tools
  if fileexists("0:/sys/spools/tool" ^ iterations ^ ".g")
    set global.splNum = 0
    M98 P{"0:/sys/spools/tool" ^ iterations ^ ".g"}
    if global.splNum == var.n
      echo >{"0:/sys/spools/tool" ^ iterations ^ ".g"} "set global.splNum = 0"
echo "SPL:D|" ^ var.n
set global.splLock = false
