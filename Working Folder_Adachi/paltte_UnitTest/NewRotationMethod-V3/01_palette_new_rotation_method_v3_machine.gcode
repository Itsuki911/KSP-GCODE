; PALETTE UNIT TEST - NEW ROTATION METHOD V3 (MACHINE) - 4 Cycles
; Synchronized 1:1 with 01_palette_new_rotation_method_v3_simulation.gcode.
; Changes from V2: Repeats the 4-step closed loop 4 times (Cycle 1..4 / 4).
; Trajectory (4-step closed loop x 4 cycles):
;   Step 1 (Down):     X283.0 Y10.9 Z30.0 -> Z-7.5  (vertical dip, V13 calibrated Y10.9 / Z-7.5)
;   Step 2 (Left):     X283.0 -> X277.0 at Z-7.5    (horizontal roll along trough floor to sloped wall corner)
;   Step 3 (Diag Up):  X277.0 Z-7.5 -> X264.6 Z30.0 (simultaneous X+Z climb along ~50-deg sloped wall)
;   Step 4 (Right):    X264.6 -> X283.0 at Z30.0    (horizontal return above rim to Step 1 start)
; PREREQUISITES BEFORE RUNNING ON HARDWARE:
;   1. printer.cfg [stepper_z] position_min must allow Z=-7.5 (e.g. position_min: -40).
;   2. Run DRY first with a hand on the physical E-stop.
; PALETTE_MODEL: newpallet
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

; Approach Step 1 start above trough center (V13 calibrated Y10.9)
G0 X283.0 Y10.9 F3000
M400
G0 Z30.0 F1200
M400

; --- New Rotation Method Cycle 1 / 4 ---
G0 Z-7.5 F600
M400
G0 X277.0 F1200
M400
G0 X264.6 Z30.0 F900
M400
G0 X283.0 F1500
M400

; --- New Rotation Method Cycle 2 / 4 ---
G0 Z-7.5 F600
M400
G0 X277.0 F1200
M400
G0 X264.6 Z30.0 F900
M400
G0 X283.0 F1500
M400

; --- New Rotation Method Cycle 3 / 4 ---
G0 Z-7.5 F600
M400
G0 X277.0 F1200
M400
G0 X264.6 Z30.0 F900
M400
G0 X283.0 F1500
M400

; --- New Rotation Method Cycle 4 / 4 ---
G0 Z-7.5 F600
M400
G0 X277.0 F1200
M400
G0 X264.6 Z30.0 F900
M400
G0 X283.0 F1500
M400

; --- Verified End-of-Cycle Origin Return (Z35.0 -> Y0 -> X0 -> G28 Z) ---
G0 Z35.0 F1200
M400
G0 Y0 F3000
G0 X0 F3000
M400
BALL_VALVE_CLOSED
G28 Z
M400
M220 S100
G0 F1500
