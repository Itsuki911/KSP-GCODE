; PALETTE UNIT TEST 1 (MACHINE) - Deepened Trough Dip ("Just lower it all the way down.")
; Synchronized 1:1 with 01_palette_dip_unit_test_simulation.gcode.
; PREREQUISITES BEFORE RUNNING ON HARDWARE:
;   1. Update printer.cfg [stepper_z] position_min: -40 (see Working Folder_Adachi/printer.cfg).
;   2. Confirm physical Z-axis downward travel reaches Z=-35.0 mm without mechanical bottoming.
;   3. Confirm the deepened palette (+35 mm trough depth, floor ~Z-37 mm) is mounted and centered at X283.0.
;   4. Confirm the vertical L-roller shaft clears the palette outer rim (Z+23 mm) at Y12.9 when Z=-35.0 mm.
;   5. Run DRY first with a hand on the physical E-stop before filling oil to half depth (~25 mm).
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

; Move over trough center at safe Z home height (Z47.250)
G0 X283.0 Y12.9 F3000
M400

; Unit Test 1: Lower straight down all the way into the deepened oil trough
G0 Z-35.0 F600
M400
G4 P2000

; Retract straight up above the palette rim (Z23 mm) and return to home
G0 Z35.0 F600
G0 Z47.250 F1200
M400
BALL_VALVE_CLOSED
G28 Z
G28 X Y
M400
M220 S100
G0 F1500
