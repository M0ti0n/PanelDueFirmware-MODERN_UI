; spool-init.g - PanelDue spool storage
; Declares the globals the spool macros share. Called through spool-lock.g, so nothing has to be added to config.g.
; Safe to run any number of times.
if !exists(global.splNum)
  global splNum = 0              ; spool number read from a toolN.g file
  global splMat = ""             ; material name, e.g. "PETG"
  global splCol = -1             ; PanelDue colour (palette index 0..63), -1 = none
  global splW = 0                ; net filament weight of a full spool, g
  global splU = 0.0              ; filament used so far, g
  global splDen = 1.24           ; density, g/cm3
  global splDia = 1.75           ; filament diameter, mm
if !exists(global.splLock)
  global splLock = false         ; a spool macro is running (see spool-lock.g)
