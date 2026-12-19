# Spool storage macros (FIL. STORAGE)

These macros keep a small spool database on the Duet for the PanelDue Modern UI **FIL. STORAGE** tab.
The panel never lists the spools. You type a spool's number, the panel shows that one spool, and you can
edit it, delete it, or put it on a tool. Needs RRF 3.5 or later.

## Installation

1. Copy all `spool-*.g` files into **`0:/sys/spools/`** (create the folder). The spool files are written into
   the same folder.
2. Count the filament each print uses. Add one line at the end of each of these files (create them if they
   do not exist):
   - `0:/sys/stop.g` (end of a print): `M98 P"0:/sys/spools/spool-used.g" F1`
   - `0:/sys/cancel.g` (cancelled print): `M98 P"0:/sys/spools/spool-used.g"`

   Create `cancel.g` even if it only has this line. Without it, RRF runs `stop.g` on a cancel too, and the
   whole job would be counted.

Nothing has to be added to `config.g`.

## Files

| File | What it does |
|---|---|
| `spool-init.g` | Declares the shared globals (`global.spl...`). Every macro runs it first. |
| `spool-find.g S<n>` | Looks spool n up and answers the panel. |
| `spool-save.g` | Saves a new or edited spool. A new spool is refused if its number is already used. |
| `spool-write.g S<n>` | Writes the globals to the spool's file. |
| `spool-assign.g S<n> L<tool>` | Puts a spool on a tool (S0 clears the tool). A spool can be on one tool only. |
| `spool-delete.g S<n>` | Deletes the spool and takes it off its tool. |
| `spool-tools.g` | Tells the panel which spool is on each tool (FIL. MANAGEMENT). |
| `spool-used.g [F1]` | Adds the filament a print used to the spools on the tools. |

## Data files

- `0:/sys/spools/<n>.g`: one file per spool. The number has no leading zeros, so 42, 042 and 0042 are all
  spool 42. The panel shows it as `#0042`.
  ```
  ; spool 42 - PanelDue spool storage, written by spool-write.g
  set global.splMat = "PETG"
  set global.splCol = 11
  set global.splW = 1000
  set global.splU = 360.5
  set global.splDen = 1.27
  set global.splDia = 1.75
  ```
  `splCol` is the panel's colour (palette index 0 to 63, -1 for none). `splW` is the net filament weight
  of a full spool in g. `splU` is the grams used so far. `splDen` is the density (from the panel's material
  table). `splDia` is the filament diameter in mm. You can edit these files in DWC. To correct a spool
  after weighing it, change `splU`.
- `0:/sys/spools/tool<t>.g`: which spool is on tool t (`set global.splNum = 42`, 0 = none).

## How the panel talks to the macros

The panel sends `M98 P"0:/sys/spools/spool-....g" ...`. The macros answer with `echo` lines that start with
`SPL:`. The panel reads them and keeps them out of the console:

```
SPL:F|number|material|colour|weight|used|tool     found (tool -1 = not on a tool)
SPL:N|number                                      no spool with this number
SPL:T|tool|number|weight|used                     spool on a tool (number 0 = none)
SPL:S|result|number                               saved (0), bad number (1), number already used (2)
SPL:A|0|number|tool                               put on a tool
SPL:D|number                                      deleted
```

Putting a spool on a tool is only a label. Nothing moves, and nothing is loaded or unloaded.

## How usage is counted

`spool-used.g` takes the slicer's filament usage per extruder (`job.file.filament`, the same numbers the
JOB tiles show) and converts it to grams with the spool's diameter and density. A tool's first extruder is
matched with the same position in that list. For a cancelled print, only the part printed so far
(file position / file size) is counted. It is an estimate: purges and filament loads done by macros are not
counted.
