; MACHINE CANDIDATE V4 - Full cycle integrating hardware-verified palette Integration-Test + V3 coating.
; Synchronized 1:1 with testPaint_finalReviced_v4_simulation.gcode.
; Palette section (Part 1 Dip + Part 2 3x Ramp Wipe) and end-of-cycle return (Part 4) are
; built from the hardware-verified unit tests (BeforeRevice/V3 Dip + V2 Ramp Wipe).
; PREREQUISITES BEFORE RUNNING ON HARDWARE:
;   1. printer.cfg [stepper_z] position_min must allow Z=-4.5 (e.g. position_min: -40).
;   2. Coating section (Part 3: C1-C5, Raised 2, Raised 1, Inner) has NOT yet been hardware-tested:
;      RUN DRY FIRST with a hand on the physical E-stop to verify all clearances and Z heights.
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

; --- Part 1: Hardware-Verified Trough Dip (BeforeRevice V3) ---
G0 X283.0 Y5.9 F3000
M400
G0 Z-4.5 F600
M400
G4 P2000
G0 Z35.0 F600
M400

; --- Transition over partition to 7-degree ramp start at Z35.0 ---
G0 X268.0 F1500
M400
G0 Z9.80 F600
M400

; --- Part 2: Hardware-Verified 7-Degree Ramp Wipe x3 (V2, Tentative 3x) ---
; Cycle 1 / 3
G0 X262.0 Z11.95 F1500
G0 X256.0 Z14.08 F1500
G0 X249.0 Z16.50 F1500
G0 Z35.0 F1200
G0 X268.0 F3000
G0 Z9.80 F600

; Cycle 2 / 3
G0 X262.0 Z11.95 F1500
G0 X256.0 Z14.08 F1500
G0 X249.0 Z16.50 F1500
G0 Z35.0 F1200
G0 X268.0 F3000
G0 Z9.80 F600

; Cycle 3 / 3
G0 X262.0 Z11.95 F1500
G0 X256.0 Z14.08 F1500
G0 X249.0 Z16.50 F1500
G0 Z35.0 F1200
G0 X268.0 F3000
M400
G0 Z47.250 F1200

; --- Part 3: Workpiece Coating (V3 46 mm L-shaped roller paths) ---
; C1 and C2: the inner end clears Raised 1. Y54 gives r80..126.
G0 X39 Y54 F7500
G0 Z18.25 F1200
G0 X55 F7500
G0 X39 F7500
G0 Z35 F1200

G0 X80 F7500
G0 Z18.25 F1200
G0 X96 F7500
G0 X80 F7500
G0 Z35 F1200

; C3: Y70 gives r64..110.
G0 X122 Y70 F7500
G0 Z18.25 F1200
G0 X138 F7500
G0 X122 F7500
G0 Z35 F1200

; C4 and C5: Y74 gives r60..106, covering the dia 20 bosses at r92.9.
; Keeps the roller away from the palette corners at working Z.
G0 X217 Y74 F7500
G0 Z18.25 F1200
G0 X233 F7500
G0 X217 F7500
G0 Z47.250 F1200

G0 X302.5 F7500
G0 Z18.25 F1200
G0 X319 F7500
G0 X302.5 F7500
G0 Z35 F1200

; Raised 2 model r55..75 is inside the Y105 footprint r29..75.
G0 X250 Y105 F7500
G0 Z29.25 F1200
G0 X295 F7500
G0 X250 F7500
G0 X295 F7500
G0 Z35 F1200

; Raised 1 model r52.5..77.5 is inside the Y102 footprint r32..78.
G0 X30 Y102 F7500
G0 Z29.25 F1200
G0 X95 F7500
G0 X30 F7500
G0 X95 F7500
G0 Z35 F1200

; Inner ring r38..50: Y132 (r_shaft=48) gives r2..48 while keeping holder clear of Raised 1 (r_in=52.5).
G0 X0 Y132 F7500
G0 Z18.25 F1200
G0 X360 F7500
G0 X0 F7500

; --- Part 4: Hardware-Verified End-of-Cycle Origin Return ---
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
