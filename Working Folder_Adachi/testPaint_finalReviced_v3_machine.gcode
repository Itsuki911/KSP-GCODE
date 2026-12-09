; MACHINE CANDIDATE v3 - EXECUTION HOLD. All commands below are disabled.
; Release requires measuring the 56 mm roller endpoints relative to the holder,
; palette location and Z, and actual roller-to-workpiece contact Z.
; To restore wet operation, provide a palette or loading path that fits the
; full roller and verify valve timing. The existing groove and ramp are too narrow
; for the original passes in the CAD model.
; The disabled dry candidate below matches the v3 simulation for review.
; PALETTE_MODEL: newpallet
; ROLLER_WIDTH_MM: 56
; X is turntable degrees, Y/Z are mm. Zero G-code offsets.
; Model assumption: roller extends inward from holder r=180-Y to r=180-Y-56.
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

; View the centered footprint above the groove (r117.3..173.3), at home Z47.250.
; The CAD floor is about 50 mm wide along the old stroke. Omit dipping and wiping.
; HOLD G0 X281.5 Y6.7 F7500
; HOLD M400

; C1 and C2: move the inner end outside Raised 1. Y44 gives r80..136.
; HOLD G0 X39 Y44 F7500
; HOLD G0 Z18.25 F1200
; HOLD G0 X55 F7500
; HOLD G0 X39 F7500
; HOLD G0 Z35 F1200

; HOLD G0 X80 F7500
; HOLD G0 Z18.25 F1200
; HOLD G0 X96 F7500
; HOLD G0 X80 F7500
; HOLD G0 Z35 F1200

; C3 through C5: Y65 gives r59..115. Keep the outer end away from the palette.
; HOLD G0 X122 Y65 F7500
; HOLD G0 Z18.25 F1200
; HOLD G0 X138 F7500
; HOLD G0 X122 F7500
; HOLD G0 Z35 F1200

; HOLD G0 X217 F7500
; HOLD G0 Z18.25 F1200
; HOLD G0 X225.5 F7500
; HOLD G0 X217 F7500
; HOLD G0 Z47.250 F1200

; HOLD G0 X310.5 F7500
; HOLD G0 Z18.25 F1200
; HOLD G0 X319 F7500
; HOLD G0 X310.5 F7500
; HOLD G0 Z35 F1200

; Raised 2 model r55..75 is inside the Y105 footprint r19..75.
; HOLD G0 X250 Y105 F7500
; HOLD G0 Z29.25 F1200
; HOLD G0 X295 F7500
; HOLD G0 X250 F7500
; HOLD G0 X295 F7500
; HOLD G0 Z35 F1200

; Raised 1 model r52.5..77.5 is inside the Y102 footprint r22..78.
; HOLD G0 X30 Y102 F7500
; HOLD G0 Z29.25 F1200
; HOLD G0 X95 F7500
; HOLD G0 X30 F7500
; HOLD G0 X95 F7500
; HOLD G0 Z35 F1200

; Inner ring r38..50: Y132 keeps holder clearance. Outer 2 mm are outside
; the nominal roller footprint. The inner end projects 8 mm past the center.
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
