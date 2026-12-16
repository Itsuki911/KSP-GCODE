; PALETTE UNIT TEST - DEEPER VERSION V1 (DIP ONLY, MACHINE)
; Synchronized 1:1 with 01_palette_dip_deeper_unit_test_v1_simulation.gcode.
; Target hardware: New deeper palette (Technical Part Dimension Drawing.png)
;   - Overall envelope: 144.88 mm x 93.32 mm (old newpallet.stl: 144.88 mm x 94.32 mm)
;   - Total depth: 102.00 mm (25.00 mm flange + 77.00 mm step) vs old 30.00 mm -> +72.00 mm deeper
;   - Lower deep pocket: 46.20 mm outer height (40.00 / 38.00 mm inner) vs old trough floor center
;     -> Deep pocket center shifts 11.42 mm toward far (+X) end -> +4.5 deg at r_mid=146.1 mm
;   - Lower inner width: ~50.3-50.6 mm (old ~45.3-48.8 mm) -> V13 Y10.9 stays centered with more margin
; Coordinates derived from E2E V13 (old palette: X283.0 Y10.9 Z-7.5):
;   - Dip X: 283.0 + 4.5 = 287.5 deg (clears 44.70 mm sloped wall by ~8-10 mm on both sides)
;   - Dip Y: 10.9 mm (unchanged from V13)
;   - Dip Z: -7.5 - 72.0 = -79.5 mm (matches V13 floor clearance at +72.0 mm deeper floor)
;   - Motion: Vertical Dip (Up and Down) ONLY - NO wipe motion.
; PREREQUISITES BEFORE RUNNING ON HARDWARE:
;   1. Update printer.cfg [stepper_z] position_min to -90 (or -85) and run FIRMWARE_RESTART.
;      With position_min: -40, Klipper will reject G0 Z-79.5 ("Move out of range").
;   2. VERIFY PHYSICAL Z-AXIS DOWNWARD TRAVEL FIRST!
;      Z47.250 -> Z-79.5 requires 126.75 mm of downward travel. Confirm the Z rail/leadscrew
;      and roller arm can descend 126.75 mm without bottoming out or hitting the palette rim.
;   3. Run DRY first with a hand on the physical E-stop.
; PALETTE_MODEL: newpallet_deep35
; WORKPIECE_MODEL: measured_outer_spans
; ROLLER_WIDTH_MM: 46
; ROLLER_OUTBOARD_MM: 0
; ROLLER_DIAMETER_MM: 20
; Z_MIN_MM: -90

G21
G90
M220 S100
SET_GCODE_OFFSET X=0 Y=0 Z=0 MOVE=0
M400
BALL_VALVE_CLOSED
G28 Z
G28 X Y
G0 F1500

; Move over new deeper trough pocket center (X287.5 = V13 X283.0 + 4.5 deg, Y10.9) at Z47.250
G0 X287.5 Y10.9 F3000
M400

; Dip straight down into deeper trough (Z-79.5 = V13 Z-7.5 - 72.0 mm)
G0 Z-79.5 F600
M400
G4 P2000

; Retract straight up above palette rim to safe travel height Z35.0
G0 Z35.0 F600
M400

; --- Verified End-of-Cycle Origin Return (Z35.0 -> Y0 -> X0 -> G28 Z) ---
G0 Y0 F3000
G0 X0 F3000
M400
BALL_VALVE_CLOSED
G28 Z
M400
M220 S100
G0 F1500
