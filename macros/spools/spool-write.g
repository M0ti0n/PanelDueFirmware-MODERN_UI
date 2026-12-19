; spool-write.g S<number> - PanelDue spool storage
; Writes the spool globals to the spool's own file 0:/sys/spools/<number>.g (the number without leading zeros).
; Called by spool-save.g and spool-used.g.
var f = "0:/sys/spools/" ^ floor(param.S) ^ ".g"
echo >{var.f} "; spool " ^ floor(param.S) ^ " - PanelDue spool storage, written by spool-write.g"
echo >>{var.f} "set global.splMat = """ ^ global.splMat ^ """"
echo >>{var.f} "set global.splCol = " ^ global.splCol
echo >>{var.f} "set global.splW = " ^ global.splW
echo >>{var.f} "set global.splU = " ^ global.splU
echo >>{var.f} "set global.splDen = " ^ global.splDen
echo >>{var.f} "set global.splDia = " ^ global.splDia
