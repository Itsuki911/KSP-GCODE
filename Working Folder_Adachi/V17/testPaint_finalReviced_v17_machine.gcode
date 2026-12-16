; MACHINE CANDIDATE V17 - Full cycle refined from V16.
; Synchronized 1:1 with testPaint_finalReviced_v17_simulation.gcode.
; Changes from V16:
;   - Part 1 (Dip):       Increased NewRotationMethod from 6 cycles to 7 cycles:
;                           Cycles 1-6: X283.0 Z30.0 -> Z-7.5 -> X277.0 -> X264.6 Z30.0 -> X283.0
;                           Cycle 7:    X283.0 Z30.0 -> Z-7.5 -> X277.0 -> X264.6 Z30.0
;   - Dip -> Wipe Trans:  Z30.0 -> Z35.0 -> X268.0 Y10.9 -> Z3.80 (-2.0 mm lower from V16)
;   - Part 2 (Flat Wipe): -2.0 mm lower from V16 (Y10.9, Z5.80 -> Z3.80 flat x3)
;   - Part 3 (C1..C5):    UNCHANGED from V16
;   - 1st Raised (X250):  UNCHANGED from V16 (Y90.0, Z27.25)
;   - 2nd Raised (X30):   UNCHANGED from V16 (Y87.0, Z27.25)
;   - Part 5 (Inner):     UNCHANGED from V16 (Y122.5, Z18.25)
;   - Part 6 (Return):    UNCHANGED from V16 (Z35.0 -> Y0 -> X0 -> G28 Z)
; PREREQUISITES:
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

; --- Part 1: NewRotationMethod Dip (7 cycles, Y10.9, Z-7.5) ---
G0 X283.0 Y10.9 F3000
M400
G0 Z30.0 F1200
M400

; Cycle 1 / 7
G0 Z-7.5 F600
M400
G0 X277.0 F1200
M400
G0 X264.6 Z30.0 F900
M400
G0 X283.0 F1500
M400

; Cycle 2 / 7
G0 Z-7.5 F600
M400
G0 X277.0 F1200
M400
G0 X264.6 Z30.0 F900
M400
G0 X283.0 F1500
M400

; Cycle 3 / 7
G0 Z-7.5 F600
M400
G0 X277.0 F1200
M400
G0 X264.6 Z30.0 F900
M400
G0 X283.0 F1500
M400

; Cycle 4 / 7
G0 Z-7.5 F600
M400
G0 X277.0 F1200
M400
G0 X264.6 Z30.0 F900
M400
G0 X283.0 F1500
M400

; Cycle 5 / 7
G0 Z-7.5 F600
M400
G0 X277.0 F1200
M400
G0 X264.6 Z30.0 F900
M400
G0 X283.0 F1500
M400

; Cycle 6 / 7
G0 Z-7.5 F600
M400
G0 X277.0 F1200
M400
G0 X264.6 Z30.0 F900
M400
G0 X283.0 F1500
M400

; Cycle 7 / 7 (exits directly to wipe transition from X264.6 Z30.0)
G0 Z-7.5 F600
M400
G0 X277.0 F1200
M400
G0 X264.6 Z30.0 F900
M400

; --- Transition from NewRotationMethod Cycle 7/7 (X264.6 Z30.0) to flat wipe start (X268.0 Y10.9 Z3.80) ---
G0 Z35.0 F1200
M400
G0 X268.0 Y10.9 F1500
M400
G0 Z3.80 F600
M400

; --- Part 2: Flat Wipe x3 (Y10.9, -2.0 mm lower from V16: Z5.80 -> Z3.80 flat, 3 cycles) ---
; Cycle 1 / 3
G0 X249.0 F1500
G0 Z35.0 F1200
G0 X268.0 F3000
G0 Z3.80 F600

; Cycle 2 / 3
G0 X249.0 F1500
G0 Z35.0 F1200
G0 X268.0 F3000
G0 Z3.80 F600

; Cycle 3 / 3
G0 X249.0 F1500
G0 Z35.0 F1200
G0 X268.0 F3000
M400
G0 Z47.250 F1200; Clear palette before traveling to C1

; --- Part 3: C1..C5 ---
; C1 (-3.0 mm outward, -1.0 mm Z from V12: Y64.0 -> Y61.0, Z18.25 -> Z17.25)
G0 X39 Y61.0 F7500
G0 Z17.25 F1200
G0 X55 F7500
G0 X39 F7500
G0 Z35.0 F1200

; C2 (-3.0 mm outward, -1.0 mm Z from V12: Y62.0 -> Y59.0, Z18.25 -> Z17.25)
G0 X80 Y59.0 F7500
G0 Z17.25 F1200
G0 X96 F7500
G0 X80 F7500
G0 Z35.0 F1200

; C3 (-3.0 mm outward, -1.0 mm Z from V12: Y65.4 -> Y62.4, Z18.25 -> Z17.25)
G0 X122 Y62.4 F7500
G0 Z17.25 F1200
G0 X138 F7500
G0 X122 F7500
G0 Z35.0 F1200

; C4 (unchanged: Y65.4)
G0 X217 Y65.4 F7500
G0 Z18.25 F1200
G0 X233 F7500
G0 X217 F7500
G0 Z47.250 F1200; Clear palette before rotating to C5

; C5 (unchanged: Y65.4)
G0 X302.5 Y65.4 F7500
G0 Z18.25 F1200
G0 X319 F7500
G0 X302.5 F7500
G0 Z35.0 F1200

; --- Part 4: Raised 2 & Raised 1 ---
; 1st Raised (tray-side 1-screw, X250..295): unchanged from V16 (Y90.0, Z27.25)
G0 X250 Y90.0 F7500
G0 Z27.25 F1200
G0 X295 F7500
G0 X250 F7500
G0 X295 F7500
G0 Z35.0 F1200

; 2nd Raised (opposite-side 2-screw, X30..95): unchanged from V16 (Y87.0, Z27.25)
G0 X30 Y87.0 F7500
G0 Z27.25 F1200
G0 X95 F7500
G0 X30 F7500
G0 X95 F7500
G0 Z35.0 F1200

; --- Part 5: Inner Ring (Y122.5, -1.0 mm Z from V12: Z19.25 -> Z18.25) ---
G0 X0 Y122.5 F7500
G0 Z18.25 F1200
G0 X360 F7500
G0 X0 F7500

; --- Part 6: Verified End-of-Cycle Origin Return ---
M400
BALL_VALVE_CLOSED
G0 Z35.0 F1200
M400
G0 Y0 F3000
G0 X0 F3000
M400
G28 Z
M400
M220 S100
G0 F1500
