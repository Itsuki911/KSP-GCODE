; MACHINE CANDIDATE v3 - EXECUTION HOLD. All commands below are disabled.
; Release requires measuring the 56 mm roller endpoints relative to the holder,
; palette location and Z, and actual roller-to-workpiece contact Z.
; To restore wet operation, provide a palette or loading path that fits the
; full roller and verify valve timing. The existing groove and ramp are too narrow
; for the original passes in the CAD model.
; The disabled dry candidate below matches testPaint_finalReviced_v3_simulation.gcode 1:1.
; PALETTE_MODEL: newpallet
; WORKPIECE_MODEL: measured_outer_spans
; ROLLER_WIDTH_MM: 56
; ROLLER_OUTBOARD_MM: 20
; ROLLER_DIAMETER_MM: 20
; X is turntable degrees, Y/Z are mm. Zero G-code offsets.
; Video estimates: outer +20 mm and inner -36 mm from shaft r=180-Y, diameter near 20 mm.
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

; Groove: 4 dry round trips above the rim. Y26.7 gives r117.3..173.3.
; The CAD groove is about 50 mm wide. Keep the valve closed and the roller above the walls.
; HOLD G0 X276.5 Y26.7 F7500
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

; C1 and C2: the inner end clears Raised 1. Y64 gives r80..136.
; HOLD G0 X39 Y64 F7500
; HOLD G0 Z18.25 F1200
; HOLD G0 X55 F7500
; HOLD G0 X39 F7500
; HOLD G0 Z35 F1200

; HOLD G0 X80 F7500
; HOLD G0 Z18.25 F1200
; HOLD G0 X96 F7500
; HOLD G0 X80 F7500
; HOLD G0 Z35 F1200

; C3: Y85 gives r59..115.
; HOLD G0 X122 Y85 F7500
; HOLD G0 Z18.25 F1200
; HOLD G0 X138 F7500
; HOLD G0 X122 F7500
; HOLD G0 Z35 F1200

; C4 and C5: Y94 gives r50..106, covering the Ø20 bosses at r92.9.
; This keeps the wider cylinder away from the palette corners at working Z.
; HOLD G0 X217 Y94 F7500
; HOLD G0 Z18.25 F1200
; HOLD G0 X233 F7500
; HOLD G0 X217 F7500
; HOLD G0 Z47.250 F1200

; HOLD G0 X302.5 F7500
; HOLD G0 Z18.25 F1200
; HOLD G0 X319 F7500
; HOLD G0 X302.5 F7500
; HOLD G0 Z35 F1200

; Raised 2 model r55..75 is inside the Y125 footprint r19..75.
; HOLD G0 X250 Y125 F7500
; HOLD G0 Z29.25 F1200
; HOLD G0 X295 F7500
; HOLD G0 X250 F7500
; HOLD G0 X295 F7500
; HOLD G0 Z35 F1200

; Raised 1 model r52.5..77.5 is inside the Y122 footprint r22..78.
; HOLD G0 X30 Y122 F7500
; HOLD G0 Z29.25 F1200
; HOLD G0 X95 F7500
; HOLD G0 X30 F7500
; HOLD G0 X95 F7500
; HOLD G0 Z35 F1200

; Inner ring r38..50: Y150 gives a projected footprint from -6 to +50 mm.
; HOLD G0 X0 Y150 F7500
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
