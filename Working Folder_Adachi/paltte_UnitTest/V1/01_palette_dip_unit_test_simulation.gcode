; PALETTE UNIT TEST 1 (SIMULATION) - Deepened Trough Dip ("Just lower it all the way down.")
; Purpose: Verify vertical dip into the +35 mm deepened oil trough (floor Z-37 mm, half-depth oil Z-12 mm)
;          so the entire 20 mm diameter L-shaped roller is submerged.
; PALETTE_MODEL: newpallet_deep35
; WORKPIECE_MODEL: measured_outer_spans
; ROLLER_WIDTH_MM: 46
; ROLLER_OUTBOARD_MM: 0
; ROLLER_DIAMETER_MM: 20
; Z_MIN_MM: -40
; X is turntable degrees, Y/Z are mm. Zero G-code offsets.
; Holder Y12.9 (r_shaft=167.1) -> 46 mm roller spans r=[121.1, 167.1] inside trough [120.5, 170.0].
; Trough flat floor spans X277..289 (center X283.0) at Z=-37.0 mm -> dip to Z=-35.0 mm (+2.0 mm clearance).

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

; Unit Test 1: Lower straight down all the way into the deepened oil trough
G0 Z-35.0 F600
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
