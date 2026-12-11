; PALETTE UNIT TEST 1 - BEFORE REVISE (SIMULATION)
; Pre-revision trough depth ("Current version" before the +3.5 cm / +35 mm deepening),
; matching the vertical trough geometry assumed in full-cycle v1/v2 (PALETTE_MODEL: newpallet).
; Purpose: Verify straight vertical dip ("Just lower it all the way down.") into the
;          original trough (floor Z=-2.0 mm, rim top Z=+23.0 mm) with the 46 mm L-shaped roller.
; PALETTE_MODEL: newpallet
; WORKPIECE_MODEL: measured_outer_spans
; ROLLER_WIDTH_MM: 46
; ROLLER_OUTBOARD_MM: 0
; ROLLER_DIAMETER_MM: 20
; X is turntable degrees, Y/Z are mm. Zero G-code offsets.
; Holder Y12.9 (r_shaft=167.1) -> 46 mm roller spans r=[121.1, 167.1] inside trough [120.5, 170.0].
; Original trough flat floor spans X277..289 (center X283.0) at Z=-2.0 mm (35 mm higher than deep35).
; Dip target Z=0.5 mm (+2.5 mm above floor, matches v2 groove Z0.5, stays within position_min: 0).

G21
G90
M220 S100
SET_GCODE_OFFSET X=0 Y=0 Z=0 MOVE=0
M400
BALL_VALVE_CLOSED
G28 Z
G28 X Y
G0 F1500

; Move over trough center at safe Z home height (Z47.250)
G0 X283.0 Y12.9 F3000
M400

; Unit Test 1 (BeforeRevice): Lower straight down into the original (un-deepened) trough
G0 Z0.5 F600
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
