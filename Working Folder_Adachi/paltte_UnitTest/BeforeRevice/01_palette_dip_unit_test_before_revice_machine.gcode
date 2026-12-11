; PALETTE UNIT TEST 1 - BEFORE REVISE (MACHINE)
; Synchronized 1:1 with 01_palette_dip_unit_test_before_revice_simulation.gcode.
; Pre-revision trough depth ("Current version" before the +3.5 cm / +35 mm deepening),
; matching the vertical trough geometry assumed in full-cycle v1/v2 (PALETTE_MODEL: newpallet).
; PREREQUISITES BEFORE RUNNING ON HARDWARE:
;   1. Confirm the original (un-deepened) palette (floor ~Z-2.0 mm, rim Z+23.0 mm) is mounted
;      and centered at X283.0.
;   2. Confirm Z=0.5 mm leaves positive clearance above the physical trough floor without bottoming
;      (works with standard position_min: 0 as well as position_min: -40).
;   3. Confirm the 46 mm L-roller (Y12.9 -> r=121.1..167.1 mm) and vertical shaft clear both
;      trough walls (~r=120.5..170.0 mm) during descent and ascent.
;   4. Run DRY first with a hand on the physical E-stop before adding oil.
; PALETTE_MODEL: newpallet
; WORKPIECE_MODEL: measured_outer_spans
; ROLLER_WIDTH_MM: 46
; ROLLER_OUTBOARD_MM: 0
; ROLLER_DIAMETER_MM: 20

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
