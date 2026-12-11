; PALETTE UNIT TEST 2 - V2 (MACHINE) - 7-Degree Ramp Wipe (Single Cycle)
; Synchronized 1:1 with 02_palette_ramp_wipe_unit_test_v2_simulation.gcode.
; Hardware-tuned revision of ../V1/02_palette_ramp_wipe_unit_test_machine.gcode
; based on real-machine test video (2026-12-11):
;   1. Shift 7.0 mm outward (Y12.9 -> Y5.9) to fix the right-side (inner) offset.
;   2. Lower all ramp Z heights by 5.0 mm (Z14.80..21.50 -> Z9.80..16.50) to reach the ramp surface.
;   3. Fix end-of-cycle return: lift to Z35.0, explicitly return Y0 and X0 at Z35.0, then G28 Z.
; PREREQUISITES BEFORE RUNNING ON HARDWARE:
;   1. Run DRY first with a hand on the physical E-stop to verify ramp contact at Z9.80..16.50.
;   2. Confirm 7 mm outward shift (Y5.9) clears both ramp side walls during the full stroke.
;   3. All Z targets are >= Z9.80 mm (works with both position_min: 0 and position_min: -40).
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

; Approach right end of the 7-degree ramp shifted 7 mm outward (Y12.9 -> Y5.9), then lower 5 mm deeper
G0 X268.0 Y5.9 F3000
M400
G0 Z9.80 F600
M400

; Unit Test 2 V2 (1 cycle): Start from bottom line -> move UP 7-deg slope (right to left, -5 mm Z)
G0 X262.0 Z11.95 F1500
G0 X256.0 Z14.08 F1500
G0 X249.0 Z16.50 F1500
; Lift straight UP above ramp and side walls (Z23..25 mm)
G0 Z35.0 F1200
; Return horizontally LEFT to RIGHT over the ramp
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

; Home Z cleanly from Z35.0 (avoids commanding G28 Z while already on Z47.250 endstop)
BALL_VALVE_CLOSED
G28 Z
M400
M220 S100
G0 F1500
