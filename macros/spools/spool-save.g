; spool-save.g S<number> C<1 = new, 0 = edit> A"<material>" K<colour> W<weight g> U<used g, -1 = keep> D<density>
; PanelDue spool storage. Answers SPL:S|result|number: 0 saved, 1 bad number, 2 a new spool's number is already used.
M98 P"0:/sys/spools/spool-lock.g"
var n = floor(param.S)
var f = "0:/sys/spools/" ^ var.n ^ ".g"
if var.n < 1 || var.n > 9999
  echo "SPL:S|1|" ^ var.n
elif param.C == 1 && fileexists(var.f)
  echo "SPL:S|2|" ^ var.n
else
  ; start from what is stored, so values the panel does not edit (diameter, used) are kept
  set global.splU = 0.0
  set global.splDia = 1.75
  if fileexists(var.f)
    M98 P{var.f}
  set global.splMat = param.A
  set global.splCol = param.K
  set global.splW = param.W
  set global.splDen = param.D
  if param.U >= 0
    set global.splU = param.U
  M98 P"0:/sys/spools/spool-write.g" S{var.n}
  echo "SPL:S|0|" ^ var.n
set global.splLock = false
