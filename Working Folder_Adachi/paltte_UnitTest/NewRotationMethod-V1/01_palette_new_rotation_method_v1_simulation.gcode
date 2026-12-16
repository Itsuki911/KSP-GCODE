; PALETTE UNIT TEST - NEW ROTATION METHOD V1 (SIMULATION) - 1 Cycle
; Trajectory from orange-text diagram (4-step closed loop, 1 cycle for V1):
;   Step 1 (Down):     X283.0 Y10.9 Z30.0 -> Z-7.5  (vertical dip, V13 calibrated Y10.9 / Z-7.5)
;   Step 2 (Left):     X283.0 -> X277.0 at Z-7.5    (horizontal roll along trough floor to sloped wall corner)
;   Step 3 (Diag Up):  X277.0 Z-7.5 -> X264.6 Z30.0 (simultaneous X+Z climb along ~50-deg sloped wall)
;   Step 4 (Right):    X264.6 -> X283.0 at Z30.0    (horizontal return above rim to Step 1 start)
; Geometry derivation:
;   - Sloped wall from CAD/images: vertical ~21.6 mm, horizontal ~17.3 mm, hypotenuse ~28.3 mm (~51 deg).
;   - At r_mid=146.1 mm (Y10.9, 46 mm L-roller center), CAD wall slope is 3.03 mm/deg (~50 deg).
;   - 20 mm diameter roller (R=10 mm) touches trough floor + wall corner at X274.8 + 1.9 deg ~= X277.0.
;   - Climbing +37.5 mm (Z-7.5 -> Z30.0) at 3.03 mm/deg gives dX = -12.4 deg -> X264.6.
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

; Approach Step 1 start above trough center (V13 calibrated Y10.9)
G0 X283.0 Y10.9 F3000
M400
G0 Z30.0 F1200
M400

; --- New Rotation Method Cycle 1 / 1 ---
; Step 1: Vertical descent into trough (V13 Dip depth Z-7.5)
G0 Z-7.5 F600
M400

; Step 2: Horizontal slide along trough floor toward sloped partition wall corner
G0 X277.0 F1200
M400

; Step 3: Diagonal climb UP along the ~50-deg sloped partition wall (simultaneous X + Z)
G0 X264.6 Z30.0 F900
M400

; Step 4: Horizontal return at Z30.0 back to Step 1 start X283.0
G0 X283.0 F1500
M400

; --- Verified End-of-Cycle Origin Return (Z35.0 -> Y0 -> X0 -> G28 Z) ---
G0 Z35.0 F1200
M400
G0 Y0 F3000
G0 X0 F3000
M400
BALL_VALVE_CLOSED
G28 Z
M400
M220 S100
G0 F1500
