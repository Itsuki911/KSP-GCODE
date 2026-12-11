; PALETTE UNIT TEST 2 - V3 (MACHINE) - Flat Ramp Wipe (Single Cycle, No 7-deg Incline)
; Synchronized 1:1 with 02_palette_ramp_wipe_unit_test_v3_simulation.gcode.
; Revision of ../V2/02_palette_ramp_wipe_unit_test_v2_machine.gcode:
;   - Removes the 7-degree Z climb (Z9.80 -> 11.95 -> 14.08 -> 16.50) that caused lifting on hardware.
;   - Holds height constant at the wipe start Z9.80 (and Y5.9) across X268.0 -> X249.0.
;   - Same single-cycle loop (wipe -> lift Z35.0 -> return X268.0 -> lower Z9.80) and origin return.
; PREREQUISITE: Run DRY first with a hand on the physical E-stop to verify flat wipe contact at Z9.80.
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

; Approach right end of the wipe section (Y5.9), then lower to wipe start height Z9.80
G0 X268.0 Y5.9 F3000
M400
G0 Z9.80 F600
M400

; Unit Test 2 V3 (1 cycle): Flat wipe at constant Z9.80 and Y5.9 (no 7-deg incline)
G0 X249.0 F1500
; Lift straight UP above ramp and side walls (Z23..25 mm)
G0 Z35.0 F1200
; Return horizontally LEFT to RIGHT over the wipe section
G0 X268.0 F3000
; Lower straight DOWN back to the start line (completes 1 cycle)
G0 Z9.80 F600
M400

; Retract straight up to safe travel height Z35.0
G0 Z35.0 F1200
M400

; Explicitly return Y and X to origin (0, 0) while clear at Z35.0
G0 Y0 F3000
G0 X0 F3000
M400

; Home Z cleanly from Z35.0
BALL_VALVE_CLOSED
G28 Z
M400
M220 S100
G0 F1500
