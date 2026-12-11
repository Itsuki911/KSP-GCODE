; PALETTE UNIT TEST 1 - BEFORE REVISE V3 (MACHINE)
; Synchronized 1:1 with 01_palette_dip_unit_test_before_revice_v3_simulation.gcode.
; Fixes both issues observed in V1 and V2 hardware test videos (2026-12-11):
;   1. Keeps Y5.9 (confirmed centered in V2 video).
;   2. Targets Z-4.5 (5 mm deeper than V1's Z0.5).
;      IMPORTANT: On Mainsail/Klipper, you MUST set [stepper_z] position_min: -40 (or -10)
;      in the machine's printer.cfg and run FIRMWARE_RESTART before executing this file!
;      With position_min: 0, Klipper rejects G0 Z-4.5 ("Move out of range") and Z will not move.
;   3. Fixes V1's end-of-cycle return failure: retracts to Z35.0, explicitly returns Y0 and X0
;      at Z35.0, then runs G28 Z cleanly from Z35.0 (instead of slamming Z47.250 before G28 Z).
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

; Move over trough center (7 mm outward from V1, verified centered in V2 video) at Z47.250
G0 X283.0 Y5.9 F3000
M400

; Unit Test 1 (BeforeRevice V3): Lower 5 mm deeper than V1 (Z0.5 -> Z-4.5)
G0 Z-4.5 F600
M400
G4 P2000

; Retract straight up above the palette rim (Z23 mm) to safe travel height Z35.0
G0 Z35.0 F600
M400

; Explicitly return Y and X to origin (0, 0) while clear at Z35.0
G0 Y0 F3000
G0 X0 F3000
M400

; Home Z cleanly from Z35.0 (avoids commanding G28 Z while already on Z47.250 endstop)
BALL_VALVE_CLOSED
G28 Z
M400
M220 S100
G0 F1500
