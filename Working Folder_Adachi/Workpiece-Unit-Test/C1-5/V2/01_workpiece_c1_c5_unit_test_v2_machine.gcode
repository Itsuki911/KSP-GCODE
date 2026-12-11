; WORKPIECE UNIT TEST 1 - C1..C5 V2 (MACHINE)
; Synchronized 1:1 with 01_workpiece_c1_c5_unit_test_v2_simulation.gcode.
; Hardware-tuned revision of ../V1/01_workpiece_c1_c5_unit_test_v1_machine.gcode:
;   - C1: +2.0 mm further inward (Y56.0 -> Y58.0)
;   - C2: +3.0 mm further inward (Y55.0 -> Y58.0)
;   - C3: unchanged (Y61.4)
;   - C4: unchanged (Y65.4)
;   - C5: unchanged (Y65.4)
; Includes verified end-of-cycle origin return (Z35.0 -> Y0 -> X0 -> G28 Z).
; PREREQUISITE: Run DRY first with a hand on the physical E-stop to verify C1..C5 clearances.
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

; --- C1: +2.0 mm further inward from V1 (Y56.0 -> Y58.0) ---
G0 X39 Y58.0 F7500
G0 Z18.25 F1200
G0 X55 F7500
G0 X39 F7500
G0 Z35.0 F1200

; --- C2: +3.0 mm further inward from V1 (Y55.0 -> Y58.0) ---
G0 X80 Y58.0 F7500
G0 Z18.25 F1200
G0 X96 F7500
G0 X80 F7500
G0 Z35.0 F1200

; --- C3: unchanged from V1 (Y61.4) ---
G0 X122 Y61.4 F7500
G0 Z18.25 F1200
G0 X138 F7500
G0 X122 F7500
G0 Z35.0 F1200

; --- C4: unchanged from V1 (Y65.4) ---
G0 X217 Y65.4 F7500
G0 Z18.25 F1200
G0 X233 F7500
G0 X217 F7500
G0 Z47.250 F1200; Clear palette before rotating to C5

; --- C5: unchanged from V1 (Y65.4) ---
G0 X302.5 Y65.4 F7500
G0 Z18.25 F1200
G0 X319 F7500
G0 X302.5 F7500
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
