; PALETTE INTEGRATION TEST - BEFORE REVISE (SIMULATION)
; Pre-revision trough depth ("Current version" before +3.5 cm deepening, PALETTE_MODEL: newpallet).
; Purpose: Integrated palette motion after BeforeRevice Dip (Unit Test 1) and Ramp Wipe (Unit Test 2) pass:
;          1. Dip 20 mm roller into original trough (floor Z=-2.0 mm -> dip Z=0.5 mm).
;          2. Lift over partition (Z=35.0 mm) to the 7-degree ramp start (X=268.0).
;          3. Perform 3 one-way excess-oil wipe cycles up the 7-degree ramp (tentative count).
; PALETTE_MODEL: newpallet
; WORKPIECE_MODEL: measured_outer_spans
; ROLLER_WIDTH_MM: 46
; ROLLER_OUTBOARD_MM: 0
; ROLLER_DIAMETER_MM: 20

G21
G90
M220 S100
SET_GCODE_OFFSET X=0 Y=0 Z=0 MOVE=0
M400
BALL_VALVE_CLOSED
G28 Z
G28 X Y
G0 F1500

; --- Part 1: Original Trough Dip (Unit Test 1 - BeforeRevice) ---
G0 X283.0 Y12.9 F3000
M400
G0 Z0.5 F600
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
