; WORKPIECE UNIT TEST 2 - RAISED 2 & RAISED 1 V1 (MACHINE)
; Synchronized 1:1 with 02_workpiece_raised_unit_test_v1_simulation.gcode.
; Hardware-tuned Raised 1 & 2 unit test derived from V4 E2E video (2026-12-11):
;   - Raised 2: -19.0 mm outward from V4 (Y105 -> Y86.0), same X250..295 / Z29.25 motion
;   - Raised 1: -20.0 mm outward from V4 (Y102 -> Y82.0), same X30..95  / Z29.25 motion
; Includes verified end-of-cycle origin return (Z35.0 -> Y0 -> X0 -> G28 Z).
; PREREQUISITE: Run DRY first with a hand on the physical E-stop to verify clearances.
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

; --- Raised Section 2: 19.0 mm outward from V4 (Y105 -> Y86.0) ---
G0 X250 Y86.0 F7500
G0 Z29.25 F1200
G0 X295 F7500
G0 X250 F7500
G0 X295 F7500
G0 Z35.0 F1200

; --- Raised Section 1: 20.0 mm outward from V4 (Y102 -> Y82.0) ---
G0 X30 Y82.0 F7500
G0 Z29.25 F1200
G0 X95 F7500
G0 X30 F7500
G0 X95 F7500
G0 Z35.0 F1200

; --- Verified End-of-Cycle Origin Return (Z35.0 -> Y0 -> X0 -> G28 Z) ---
M400
G0 Y0 F3000
G0 X0 F3000
M400
BALL_VALVE_CLOSED
G28 Z
M400
M220 S100
G0 F1500
