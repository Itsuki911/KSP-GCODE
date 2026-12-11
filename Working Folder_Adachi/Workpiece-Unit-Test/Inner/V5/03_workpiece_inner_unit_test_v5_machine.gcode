; WORKPIECE UNIT TEST 3 - INNER RING V5 (MACHINE)
; Synchronized 1:1 with 03_workpiece_inner_unit_test_v5_simulation.gcode.
; Based on collision-free V3 (Y124.5, Z18.25):
;   - Turn 1: X0 -> X360 at Z18.25
;   - Repeat x2: Lift +20 mm (Z38.25) to release lateral load -> lower back to Z18.25 -> 1 full turn
;     (Turn 2: X360 -> X0, Turn 3: X0 -> X360; total 3 turns with 2 lift/re-seat cycles)
; Includes verified end-of-cycle origin return (Z38.25 -> Y0 -> X0 -> G28 Z).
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

; --- Inner Ring: Y124.5 (collision-free from V3) ---
G0 X0 Y124.5 F7500
G0 Z18.25 F1200
G0 X360 F7500; Turn 1 (0 -> 360)

; Lift +20 mm (Z18.25 -> Z38.25), re-seat, and rotate (Repeat 1 / 2)
M400
G0 Z38.25 F1200
M400
G0 Z18.25 F1200
M400
G0 X0 F7500; Turn 2 (360 -> 0)

; Lift +20 mm (Z18.25 -> Z38.25), re-seat, and rotate (Repeat 2 / 2)
M400
G0 Z38.25 F1200
M400
G0 Z18.25 F1200
M400
G0 X360 F7500; Turn 3 (0 -> 360)

; --- Verified End-of-Cycle Origin Return (Z38.25 -> Y0 -> X0 -> G28 Z) ---
M400
BALL_VALVE_CLOSED
G0 Z38.25 F1200
M400
G0 Y0 F3000
G0 X0 F3000
M400
G28 Z
M400
M220 S100
G0 F1500
