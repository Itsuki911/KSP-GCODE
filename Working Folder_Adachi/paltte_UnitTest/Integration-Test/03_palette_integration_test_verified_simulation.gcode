; PALETTE INTEGRATION TEST (SIMULATION) - Hardware-Verified Dip (BeforeRevice/V3) + 3x Ramp Wipe (V2)
; Built directly from the two hardware-verified unit tests (2026-12-11):
;   - Unit Test 1 (Dip):       ../BeforeRevice/V3/01_palette_dip_unit_test_before_revice_v3_machine.gcode
;   - Unit Test 2 (Ramp Wipe): ../V2/02_palette_ramp_wipe_unit_test_v2_machine.gcode
; Sequence:
;   1. Dip at X283.0 Y5.9 down to Z-4.5 (2 s dwell), retract to Z35.0.
;   2. Cross partition at Z35.0 to ramp start X268.0, descend to Z9.80.
;   3. Perform 3 one-way excess-oil wipe cycles up the 7-degree ramp (Z9.80..16.50).
;   4. At safe Z35.0, explicitly return Y0 and X0, then cleanly home Z (G28 Z).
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

; --- Part 1: Hardware-Verified Trough Dip (BeforeRevice V3) ---
G0 X283.0 Y5.9 F3000
M400
G0 Z-4.5 F600
M400
G4 P2000
G0 Z35.0 F600
M400

; --- Transition over partition to 7-degree ramp start at Z35.0 ---
G0 X268.0 F1500
M400
G0 Z9.80 F600
M400

; --- Part 2: Hardware-Verified 7-Degree Ramp Wipe x3 (V2, Tentative 3x) ---
; Cycle 1 / 3
G0 X262.0 Z11.95 F1500
G0 X256.0 Z14.08 F1500
G0 X249.0 Z16.50 F1500
G0 Z35.0 F1200
G0 X268.0 F3000
G0 Z9.80 F600

; Cycle 2 / 3
G0 X262.0 Z11.95 F1500
G0 X256.0 Z14.08 F1500
G0 X249.0 Z16.50 F1500
G0 Z35.0 F1200
G0 X268.0 F3000
G0 Z9.80 F600

; Cycle 3 / 3
G0 X262.0 Z11.95 F1500
G0 X256.0 Z14.08 F1500
G0 X249.0 Z16.50 F1500
G0 Z35.0 F1200
G0 X268.0 F3000
M400

; --- Verified End-of-Cycle Origin Return (at safe Z35.0 -> Y0 -> X0 -> G28 Z) ---
G0 Y0 F3000
G0 X0 F3000
M400
BALL_VALVE_CLOSED
G28 Z
M400
M220 S100
G0 F1500
