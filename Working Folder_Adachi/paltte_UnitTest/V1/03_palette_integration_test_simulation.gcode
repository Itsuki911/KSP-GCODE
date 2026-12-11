; PALETTE INTEGRATION TEST (SIMULATION) - Unit Test 1 (Dip) + Unit Test 2 (3x Ramp Wipe)
; Purpose: Integrated palette motion after Unit Tests 1 and 2 pass individually:
;          1. Dip entire 20 mm roller into +35 mm deepened oil trough (Z=-35.0 mm).
;          2. Lift over partition (Z=35.0 mm) to the 7-degree ramp start (X=268.0).
;          3. Perform 3 one-way excess-oil wipe cycles up the 7-degree ramp (tentative count).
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

; --- Part 1: Deepened Trough Dip (Unit Test 1) ---
G0 X283.0 Y12.9 F3000
M400
G0 Z-35.0 F600
M400
G4 P2000
G0 Z35.0 F600

; --- Transition over partition to 7-degree ramp start ---
G0 X268.0 F1500
M400
G0 Z14.80 F600
M400

; --- Part 2: 7-Degree Ramp Excess-Oil Removal x3 (Unit Test 2 x3, Tentative) ---
; Cycle 1 / 3
G0 X262.0 Z16.95 F1500
G0 X256.0 Z19.08 F1500
G0 X249.0 Z21.50 F1500
G0 Z35.0 F1200
G0 X268.0 F3000
G0 Z14.80 F600

; Cycle 2 / 3
G0 X262.0 Z16.95 F1500
G0 X256.0 Z19.08 F1500
G0 X249.0 Z21.50 F1500
G0 Z35.0 F1200
G0 X268.0 F3000
G0 Z14.80 F600

; Cycle 3 / 3
G0 X262.0 Z16.95 F1500
G0 X256.0 Z19.08 F1500
G0 X249.0 Z21.50 F1500
G0 Z35.0 F1200
G0 X268.0 F3000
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
