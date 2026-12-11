; PALETTE UNIT TEST 1 - BEFORE REVISE V2 (SIMULATION)
; Hardware-tuned revision of BeforeRevice/01_palette_dip_unit_test_before_revice_simulation.gcode
; based on real-machine test video (2026-12-11):
;   1. Shift 7.0 mm outward (Y12.9 -> Y5.9, r_shaft=174.1 mm) to clear the inner trough wall.
;   2. Lower dip depth by 5.0 mm (Z0.5 -> Z-4.5 mm) so the roller reaches the real trough bottom.
; PALETTE_MODEL: newpallet
; WORKPIECE_MODEL: measured_outer_spans
; ROLLER_WIDTH_MM: 46
; ROLLER_OUTBOARD_MM: 0
; ROLLER_DIAMETER_MM: 20
; Z_MIN_MM: -40
; X is turntable degrees, Y/Z are mm. Zero G-code offsets.
; Note: On the nominal CAD model (trough r120.5..170.0, floor Z-2.0), Y5.9/Z-4.5 reflects the
;       actual hardware palette offset observed in the test video and will show CAD contact.

G21
G90
M220 S100
SET_GCODE_OFFSET X=0 Y=0 Z=0 MOVE=0
M400
BALL_VALVE_CLOSED
G28 Z
G28 X Y
G0 F1500

; Move over trough center shifted 7 mm outward (Y12.9 -> Y5.9) at safe Z home height (Z47.250)
G0 X283.0 Y5.9 F3000
M400

; Unit Test 1 (BeforeRevice V2): Lower 5 mm deeper than V1 (Z0.5 -> Z-4.5)
G0 Z-4.5 F600
M400
G4 P2000

; Retract straight up above the palette rim (Z23 mm) and return to home
G0 Z35.0 F600
G0 Z47.250 F1200
M400
BALL_VALVE_CLOSED
G28 Z
G28 X Y
M400
M220 S100
G0 F1500
