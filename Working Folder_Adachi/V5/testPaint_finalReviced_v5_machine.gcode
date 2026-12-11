; MACHINE CANDIDATE V5 - Full cycle assembled from ALL hardware-verified unit tests (2026-12-11).
; Synchronized 1:1 with testPaint_finalReviced_v5_simulation.gcode.
; Integrated unit test sources:
;   - Part 1 (Dip):       paltte_UnitTest/BeforeRevice/V3 (X283.0 Y5.9 Z-4.5, 2 s dwell)
;   - Part 2 (Flat Wipe): paltte_UnitTest/V3 x3 cycles    (X268.0 -> X249.0 at flat Z9.80, Y5.9)
;   - Part 3 (C1..C5):    Workpiece-Unit-Test/C1-5/V2     (Y58.0 / Y58.0 / Y61.4 / Y65.4 / Y65.4, Z18.25)
;   - Part 4 (Raised):    Workpiece-Unit-Test/raised/V2   (Raised 2 Y88.0, Raised 1 Y82.0, Z29.25)
;   - Part 5 (Inner):     Workpiece-Unit-Test/Inner/V6    (Y124.5, Z19.25, X0 -> X360 -> X0)
;   - Part 6 (Return):    Verified origin return          (Z35.0 -> Y0 -> X0 -> G28 Z)
; PREREQUISITES:
;   1. printer.cfg [stepper_z] position_min must allow Z=-4.5 (e.g. position_min: -40).
;   2. Run DRY first with a hand on the physical E-stop to verify full end-to-end transitions.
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

; --- Part 1: Hardware-Verified Trough Dip (BeforeRevice/V3) ---
G0 X283.0 Y5.9 F3000
M400
G0 Z-4.5 F600
M400
G4 P2000
G0 Z35.0 F600
M400

; --- Transition over partition to flat wipe start at Z35.0 ---
G0 X268.0 F1500
M400
G0 Z9.80 F600
M400

; --- Part 2: Hardware-Verified Flat Wipe x3 (paltte_UnitTest/V3, no 7-deg incline) ---
; Cycle 1 / 3
G0 X249.0 F1500
G0 Z35.0 F1200
G0 X268.0 F3000
G0 Z9.80 F600

; Cycle 2 / 3
G0 X249.0 F1500
G0 Z35.0 F1200
G0 X268.0 F3000
G0 Z9.80 F600

; Cycle 3 / 3
G0 X249.0 F1500
G0 Z35.0 F1200
G0 X268.0 F3000
M400
G0 Z47.250 F1200; Clear palette before traveling to C1

; --- Part 3: Hardware-Verified C1..C5 (Workpiece-Unit-Test/C1-5/V2) ---
; C1
G0 X39 Y58.0 F7500
G0 Z18.25 F1200
G0 X55 F7500
G0 X39 F7500
G0 Z35.0 F1200

; C2
G0 X80 Y58.0 F7500
G0 Z18.25 F1200
G0 X96 F7500
G0 X80 F7500
G0 Z35.0 F1200

; C3
G0 X122 Y61.4 F7500
G0 Z18.25 F1200
G0 X138 F7500
G0 X122 F7500
G0 Z35.0 F1200

; C4
G0 X217 Y65.4 F7500
G0 Z18.25 F1200
G0 X233 F7500
G0 X217 F7500
G0 Z47.250 F1200; Clear palette before rotating to C5

; C5
G0 X302.5 Y65.4 F7500
G0 Z18.25 F1200
G0 X319 F7500
G0 X302.5 F7500
G0 Z35.0 F1200

; --- Part 4: Hardware-Verified Raised 2 & Raised 1 (Workpiece-Unit-Test/raised/V2) ---
; Raised Section 2
G0 X250 Y88.0 F7500
G0 Z29.25 F1200
G0 X295 F7500
G0 X250 F7500
G0 X295 F7500
G0 Z35.0 F1200

; Raised Section 1
G0 X30 Y82.0 F7500
G0 Z29.25 F1200
G0 X95 F7500
G0 X30 F7500
G0 X95 F7500
G0 Z35.0 F1200

; --- Part 5: Hardware-Verified Inner Ring (Workpiece-Unit-Test/Inner/V6) ---
G0 X0 Y124.5 F7500
G0 Z19.25 F1200
G0 X360 F7500
G0 X0 F7500

; --- Part 6: Hardware-Verified End-of-Cycle Origin Return ---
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
