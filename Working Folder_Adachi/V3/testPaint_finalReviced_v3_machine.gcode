; MACHINE CANDIDATE v3 - EXECUTION HOLD. All commands below are disabled.
; Release requires measuring the 46 mm L-shaped roller endpoints relative to the holder,
; palette location and Z, and actual roller-to-workpiece contact Z.
; Confirm groove/ramp clearances and valve timing before restoring wet operation.
; The disabled dry candidate below matches testPaint_finalReviced_v3_simulation.gcode 1:1.
; PALETTE_MODEL: newpallet
; WORKPIECE_MODEL: measured_outer_spans
; ROLLER_WIDTH_MM: 46
; ROLLER_OUTBOARD_MM: 0
; ROLLER_DIAMETER_MM: 20
; X is turntable degrees, Y/Z are mm. Zero G-code offsets.
; L-shaped roller extends 46 mm inward from shaft r=180-Y -> [134-Y, 180-Y], diameter 20 mm.
; Work Z is the existing model surface +1 mm. Physical contact Z is pending.

; HOLD G21
; HOLD G90
; HOLD M220 S100
; HOLD SET_GCODE_OFFSET X=0 Y=0 Z=0 MOVE=0
; HOLD M400
; HOLD BALL_VALVE_CLOSED
; HOLD G28 Z
; HOLD G28 X Y
; HOLD G0 F1500

; Groove: 4 dry round trips above the rim. Y11.7 gives r122.3..168.3 (centered in ~50 mm groove).
; Keep the valve closed and the roller above the walls until physical Z/palette checks pass.
; HOLD G0 X276.5 Y11.7 F7500
; HOLD G0 Z28 F1200
; HOLD G0 X286.5 F5625
; HOLD G0 X276.5 F5625
; HOLD G0 X286.5 F5625
; HOLD G0 X276.5 F5625
; HOLD G0 X286.5 F5625
; HOLD G0 X276.5 F5625
; HOLD G0 X286.5 F5625
; HOLD G0 X276.5 F5625
; HOLD M400
; HOLD G0 Z35 F1200
; HOLD G0 X268 F1500
; HOLD G0 Z27.5 F1200

; Ramp: 2 dry round trips following the incline above the side walls.
; HOLD G0 X262 Z29.5 F1500
; HOLD G0 X256 Z31.5 F1500
; HOLD G0 X249 Z33.8 F1500
; HOLD G0 X256 Z31.5 F1500
; HOLD G0 X262 Z29.5 F1500
; HOLD G0 X268 Z27.5 F1500
; HOLD G0 X262 Z29.5 F1500
; HOLD G0 X256 Z31.5 F1500
; HOLD G0 X249 Z33.8 F1500
; HOLD G0 X256 Z31.5 F1500
; HOLD G0 X262 Z29.5 F1500
; HOLD G0 X268 Z27.5 F1500
; HOLD G0 Z47.250 F1200

; C1 and C2: the inner end clears Raised 1. Y54 gives r80..126.
; HOLD G0 X39 Y54 F7500
; HOLD G0 Z18.25 F1200
; HOLD G0 X55 F7500
; HOLD G0 X39 F7500
; HOLD G0 Z35 F1200

; HOLD G0 X80 F7500
; HOLD G0 Z18.25 F1200
; HOLD G0 X96 F7500
; HOLD G0 X80 F7500
; HOLD G0 Z35 F1200

; C3: Y70 gives r64..110.
; HOLD G0 X122 Y70 F7500
; HOLD G0 Z18.25 F1200
; HOLD G0 X138 F7500
; HOLD G0 X122 F7500
; HOLD G0 Z35 F1200

; C4 and C5: Y74 gives r60..106, covering the Ø20 bosses at r92.9.
; This keeps the roller away from the palette corners at working Z.
; HOLD G0 X217 Y74 F7500
; HOLD G0 Z18.25 F1200
; HOLD G0 X233 F7500
; HOLD G0 X217 F7500
; HOLD G0 Z47.250 F1200

; HOLD G0 X302.5 F7500
; HOLD G0 Z18.25 F1200
; HOLD G0 X319 F7500
; HOLD G0 X302.5 F7500
; HOLD G0 Z35 F1200

; Raised 2 model r55..75 is inside the Y105 footprint r29..75.
; HOLD G0 X250 Y105 F7500
; HOLD G0 Z29.25 F1200
; HOLD G0 X295 F7500
; HOLD G0 X250 F7500
; HOLD G0 X295 F7500
; HOLD G0 Z35 F1200

; Raised 1 model r52.5..77.5 is inside the Y102 footprint r32..78.
; HOLD G0 X30 Y102 F7500
; HOLD G0 Z29.25 F1200
; HOLD G0 X95 F7500
; HOLD G0 X30 F7500
; HOLD G0 X95 F7500
; HOLD G0 Z35 F1200

; Inner ring r38..50: Y132 (r_shaft=48) gives r2..48 while keeping holder clear of Raised 1 (r_in=52.5).
; HOLD G0 X0 Y132 F7500
; HOLD G0 Z18.25 F1200
; HOLD G0 X360 F7500
; HOLD G0 X0 F7500

; HOLD M400
; HOLD BALL_VALVE_CLOSED
; HOLD G0 Z35 F1200
; HOLD G28 Z
; HOLD G28 X Y
; HOLD M400
; HOLD M220 S100
; HOLD G0 F1500
