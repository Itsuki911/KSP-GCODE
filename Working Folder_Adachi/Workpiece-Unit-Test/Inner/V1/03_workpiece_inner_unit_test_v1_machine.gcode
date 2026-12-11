; WORKPIECE UNIT TEST 3 - INNER RING V1 (MACHINE)
; Synchronized 1:1 with 03_workpiece_inner_unit_test_v1_simulation.gcode.
; Hardware-tuned Inner ring unit test derived from V4 E2E video (2026-12-11):
;   - Inner: -12.5 mm outward from V4 (Y132 -> Y119.5), same X0 -> X360 -> X0 / Z18.25 motion
; Includes verified end-of-cycle origin return (Z35.0 -> Y0 -> X0 -> G28 Z).
; PREREQUISITE: Run DRY first with a hand on the physical E-stop to verify clearance vs Raised 1/2.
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

; --- Inner Ring: 12.5 mm outward from V4 (Y132 -> Y119.5) ---
G0 X0 Y119.5 F7500
G0 Z18.25 F1200
G0 X360 F7500
G0 X0 F7500

; --- Verified End-of-Cycle Origin Return (Z35.0 -> Y0 -> X0 -> G28 Z) ---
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
