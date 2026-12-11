; WORKPIECE UNIT TEST 3 - INNER RING V4 (MACHINE)
; Synchronized 1:1 with 03_workpiece_inner_unit_test_v4_simulation.gcode.
; Based on collision-free V3 (Y124.5, Z18.25), increasing rotation count by +1 full turn (2 -> 3 turns):
;   - Turn 1: X0 -> X360
;   - Turn 2: X360 -> X0
;   - Turn 3: X0 -> X360
; Includes verified end-of-cycle origin return (Z35.0 -> Y0 -> X0 -> G28 Z).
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

; --- Inner Ring: Y124.5 (collision-free from V3), 3 full turns ---
G0 X0 Y124.5 F7500
G0 Z18.25 F1200
G0 X360 F7500; Turn 1
G0 X0 F7500; Turn 2
G0 X360 F7500; Turn 3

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
