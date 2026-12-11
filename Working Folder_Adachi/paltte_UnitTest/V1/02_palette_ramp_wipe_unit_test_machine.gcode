; PALETTE UNIT TEST 2 (MACHINE) - 7-Degree Ramp Wipe (Single Cycle)
; Synchronized 1:1 with 02_palette_ramp_wipe_unit_test_simulation.gcode.
; PREREQUISITES BEFORE RUNNING ON HARDWARE:
;   1. Confirm palette ramp alignment (X268 = ramp start near trough, X249 = ramp upper end).
;   2. Confirm 7-degree ramp surface Z matches model (Z13.54..20.04 mm -> working Z14.80..21.50 mm).
;   3. Confirm roller radial span r=[121.1, 167.1] at Y12.9 clears both palette side walls.
;   4. Run DRY first with a hand on the physical E-stop.
; PALETTE_MODEL: newpallet_deep35
; WORKPIECE_MODEL: measured_outer_spans
; ROLLER_WIDTH_MM: 46
; ROLLER_OUTBOARD_MM: 0
; ROLLER_DIAMETER_MM: 20
; Z_MIN_MM: -40

G21
G90
M220 S100
SET_GCODE_OFFSET X=0 Y=0 Z=0 MOVE=0
M400
BALL_VALVE_CLOSED
G28 Z
G28 X Y
G0 F1500

; Approach right end of the 7-degree ramp at safe Z, then lower to the start line
G0 X268.0 Y12.9 F3000
M400
G0 Z14.80 F600
M400

; Unit Test 2 (1 cycle): Start from bottom line -> move UP 7-deg slope (right to left)
G0 X262.0 Z16.95 F1500
G0 X256.0 Z19.08 F1500
G0 X249.0 Z21.50 F1500
; Lift straight UP above ramp and side walls (Z23..25 mm)
G0 Z35.0 F1200
; Return horizontally LEFT to RIGHT over the ramp
G0 X268.0 F3000
; Lower straight DOWN back to the start line (completes 1 cycle)
G0 Z14.80 F600
M400

; Retract to safe Z and return to home
G0 Z47.250 F1200
M400
BALL_VALVE_CLOSED
G28 Z
G28 X Y
M400
M220 S100
G0 F1500
