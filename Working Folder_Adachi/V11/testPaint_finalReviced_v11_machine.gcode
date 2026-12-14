; MACHINE CANDIDATE V11 - Full cycle refined from V5 E2E video (2026-12-11).
; Synchronized 1:1 with testPaint_finalReviced_v11_simulation.gcode.
; Changes from V5:
;   - Part 1 (Dip):       +5.0 mm inward (Y5.9 -> Y10.9), -3.0 mm deeper (Z-4.5 -> Z-7.5)
;   - Part 2 (Flat Wipe): +5.0 mm inward (Y5.9 -> Y10.9), -1.0 mm lower (Z9.80 -> Z8.80), flat x3
;   - C1 / C2 / C3:       verified OK in V9, unchanged (Y64.0 / Y62.0 / Y65.4)
;   - C4 / C5:            unchanged (Y65.4 / Y65.4)
;   - 1st Raised (X250):  -1.0 mm outward from V9 (Y92.0 -> Y91.0, tray-side 1-screw)
;   - 2nd Raised (X30):   verified OK in V8, unchanged (Y85.0, opposite-side 2-screw)
;   - Inner:              -1.0 mm outward from V10 (Y123.5 -> Y122.5, Z19.25)
;   - Return:             unchanged (Z35.0 -> Y0 -> X0 -> G28 Z)
; PREREQUISITES:
;   1. printer.cfg [stepper_z] position_min must allow Z=-7.5 (e.g. position_min: -40).
;   2. Run DRY first with a hand on the physical E-stop to verify Dip Z-7.5 bottom clearance.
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

; --- Part 1: Trough Dip (+5.0 mm inward -> Y10.9, -3.0 mm deeper -> Z-7.5) ---
G0 X283.0 Y10.9 F3000
M400
G0 Z-7.5 F600
M400
G4 P2000
G0 Z35.0 F600
M400

; --- Transition over partition to flat wipe start at Z35.0 (Y10.9) ---
G0 X268.0 Y10.9 F1500
M400
G0 Z8.80 F600
M400

; --- Part 2: Flat Wipe x3 (+5.0 mm inward -> Y10.9, -1.0 mm lower -> Z8.80 flat) ---
; Cycle 1 / 3
G0 X249.0 F1500
G0 Z35.0 F1200
G0 X268.0 F3000
G0 Z8.80 F600

; Cycle 2 / 3
G0 X249.0 F1500
G0 Z35.0 F1200
G0 X268.0 F3000
G0 Z8.80 F600

; Cycle 3 / 3
G0 X249.0 F1500
G0 Z35.0 F1200
G0 X268.0 F3000
M400
G0 Z47.250 F1200; Clear palette before traveling to C1

; --- Part 3: C1..C5 ---
; C1 (-1.0 mm outward from V8: Y65.0 -> Y64.0)
G0 X39 Y64.0 F7500
G0 Z18.25 F1200
G0 X55 F7500
G0 X39 F7500
G0 Z35.0 F1200

; C2 (-1.0 mm outward from V8: Y63.0 -> Y62.0)
G0 X80 Y62.0 F7500
G0 Z18.25 F1200
G0 X96 F7500
G0 X80 F7500
G0 Z35.0 F1200

; C3 (-1.0 mm outward from V8: Y66.4 -> Y65.4)
G0 X122 Y65.4 F7500
G0 Z18.25 F1200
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
; 1st Raised (tray-side 1-screw, X250..295): -1.0 mm outward from V9 (Y92.0 -> Y91.0)
G0 X250 Y91.0 F7500
G0 Z29.25 F1200
G0 X295 F7500
G0 X250 F7500
G0 X295 F7500
G0 Z35.0 F1200

; 2nd Raised (opposite-side 2-screw, X30..95): +7.0 mm inward from V7 (Y78.0 -> Y85.0)
G0 X30 Y85.0 F7500
G0 Z29.25 F1200
G0 X95 F7500
G0 X30 F7500
G0 X95 F7500
G0 Z35.0 F1200

; --- Part 5: Inner Ring (-1.0 mm outward from V10: Y123.5 -> Y122.5, Z19.25) ---
G0 X0 Y122.5 F7500
G0 Z19.25 F1200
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
