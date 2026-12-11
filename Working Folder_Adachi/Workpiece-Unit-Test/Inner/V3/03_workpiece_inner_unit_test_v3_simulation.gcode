; WORKPIECE UNIT TEST 3 - INNER RING V3 (SIMULATION)
; Hardware-tuned revision to move away from Raised 1/2 interference:
;   - V1 was Y119.5 (interfered), V2 was Y114.5 (-5 mm outward, still interfered).
;   - V3 moves +5.0 mm inward from V1 (Y119.5 -> Y124.5, +10.0 mm inward from V2).
; Same X0 -> X360 -> X0 / Z18.25 motion + verified origin return (Z35.0 -> Y0 -> X0 -> G28 Z).
; PALETTE_MODEL: newpallet
; WORKPIECE_MODEL: measured_outer_spans
; ROLLER_WIDTH_MM: 46
; ROLLER_OUTBOARD_MM: 0
; ROLLER_DIAMETER_MM: 20
; Z_MIN_MM: -40
; X is turntable degrees, Y/Z are mm. Zero G-code offsets.

G21
G90
M220 S100
SET_GCODE_OFFSET X=0 Y=0 Z=0 MOVE=0
M400
BALL_VALVE_CLOSED
G28 Z
G28 X Y
G0 F1500

; --- Inner Ring: +5.0 mm inward from V1 (Y119.5 -> Y124.5) ---
G0 X0 Y124.5 F7500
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
