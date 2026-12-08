; MACHINE CANDIDATE - VALIDATION REQUIRED BEFORE ANY HARDWARE EXECUTION.
; Verify palette alignment, Z datum, roller contact and clearances on the machine.
; Confirm homing, endstops, valve timing and liquid isolation before wet use.
; X is turntable degrees, Y/Z are mm. All positions use zero G-code offsets.
; Aligned to measured workpiece/palette dimensions with a 20 mm L-shaped roller
; extending radially inward from the nozzle holder: roller spans [180-Y-20, 180-Y].
;
G21; Set units to millimeters
G90; Absolute positioning mode
M220 S100; Reset speed factor to 100%
SET_GCODE_OFFSET X=0 Y=0 Z=0 MOVE=0; Clear inherited offsets without moving
M400; Finish any previously queued motion before issuing initial closure
BALL_VALVE_CLOSED
; Add measured closing/settling G4 here before homing; currently unmeasured.

G28 Z; Initial Z homing (moves upward to Z=47.250)
G28 X Y; Initial XY homing (moves to X=0, Y=0 at Z=47.250)

G0 F1500; Initialize base feedrate to 1500 mm/min (25 mm/s)

; PALETTE_MODEL: newpallet
; Measured setup: tray far edge 180 mm from workpiece centre, base at Z-7 (20 mm lower).
; Groove & ramp clear interior: r=125..170 mm. Holder at Y23 (r157) -> 20 mm roller at r137..157.
; Groove span 10 degrees (X276.5..286.5), floor at Z-2 -> working Z0.5 (clears platter Z0).
G0 X276.5 F7500
G0 Y23 F7500
G0 Z0.5 F1200
M400
BALL_VALVE_OPEN
; Roller and valve response are unmeasured.

; Groove: 4 round trips
G0 X286.5 F5625
G0 X276.5 F5625
G0 X286.5 F5625
G0 X276.5 F5625
G0 X286.5 F5625
G0 X276.5 F5625
G0 X286.5 F5625
G0 X276.5 F5625
M400
BALL_VALVE_CLOSED
; Lift over the partition (wall top Z25) to the ribbed ramp with the valve closed.
G0 Z27.250 F1200
G0 X268 F1500
G0 Z14.5400 F1200

; Ramp: 2 round trips, ascending as X decreases along r=137..157 (Y23).
; Z(X) = 14.54 + 157*sin(268-X)*tan(7 deg), ~1 mm above the ribbed ramp.
G0 X262 Z16.5553 F1500
G0 X256 Z18.5484 F1500
G0 X249 Z20.8168 F1500
G0 X256 Z18.5484 F1500
G0 X262 Z16.5553 F1500
G0 X268 Z14.5400 F1500
G0 X262 Z16.5553 F1500
G0 X256 Z18.5484 F1500
G0 X249 Z20.8168 F1500
G0 X256 Z18.5484 F1500
G0 X262 Z16.5553 F1500
G0 X268 Z14.5400 F1500
M400
G0 Z47.250 F1200; Clear the palette before traveling to the first print

; Travel/coating: requested 125 planner units/s, subject to runtime limits
; Workpiece top Z17.25 -> coating Z18.25 (+1 mm); Raised top Z28.25 -> coating Z29.25 (+1 mm).

; Circle 1 Rev 1-2 (C1 at 47 deg, r105, dia 20 -> Y65 places 20 mm roller on r95..115)
G0 X39 Y65 F7500; Approach Circle 1 at palette clearance height
G0 Z18.25 F1200; Descend vertically to coating height
G0 X55 F7500;
G0 X39 F7500;
G0 Z24 F1200; Lift vertically before moving to Circle 2

; Circle 2 Rev 1 (C2 at 88 deg, r96, dia 14 -> Y74 places 20 mm roller on r86..106)
G0 X80 Y74 F7500; Move to Circle 2 at travel Z24
G0 Z18.25 F1200; Descend vertically to coating height
G0 X96 F7500;
G0 X80 F7500;
G0 Z24 F1200; Lift vertically before moving to Circle 3

; Circle 3 Rev 1-2 (C3 at 130 deg, r105, dia 20 -> Y65 places 20 mm roller on r95..115)
G0 X122 Y65 F7500; Move to Circle 3 at travel Z24
G0 Z18.25 F1200; Descend vertically to coating height
G0 X138 F7500;
G0 X122 F7500;
G0 Z24 F1200; Lift vertically before moving to Circle 4

; Circle 4 Rev 1 (C4 at 226.5 deg, r105, dia 20 -> Y65 places 20 mm roller on r95..115)
G0 X217 Y65 F7500; Move to Circle 4 at travel Z24
G0 Z18.25 F1200; Descend vertically to coating height
G0 X225.5 F7500; Stop short of palette corner (228.2 deg)
G0 X217 F7500;
G0 Z47.250 F1200; Clear the palette before rotating to Circle 5

; Circle 5 Rev 1 (C5 at 309 deg, r105, dia 20 -> Y65 places 20 mm roller on r95..115)
G0 X310.5 F7500; Rotate past palette corner (307.8 deg)
G0 Z18.25 F1200; Descend vertically to coating height
G0 X319 F7500;
G0 X310.5 F7500;
G0 Z35 F1200; Lift to Z35 (above Raised pads Z28.25) before moving to Raised Section 2

; Raised Section 2 Rev 1 (1-screw rect, r55..75, Z28.25 -> Y105 places 20 mm roller on r55..75)
G0 Y105 X250 F7500; Move to Raised Section 2 XY at Z35
G0 Z29.25 F1200; Descend vertically to Raised coating height
G0 X295 F7500;
G0 X250 F7500;
G0 X295 F7500;
G0 Z35 F1200; Lift vertically before rotating to Raised Section 1

; Raised Section 1 Rev 1 (2-screw rect, r52.5..77.5, Z28.25 -> Y105 places 20 mm roller on r55..75)
G0 X30 F7500; Rotate at Z35
G0 Z29.25 F1200; Descend vertically to Raised coating height
G0 X95 F7500;
G0 X30 F7500;
G0 X95 F7500;
G0 Z35 F1200; Lift to Z35 before moving inward to Inner Circle

; Inner coating: two full turns, one in each direction within the 0..360 X limit.
; Inner rim r38..50 (Z17.25). Y132 (r_holder=48) places 20 mm roller on r28..48 while
; keeping the nozzle holder clear of Raised 1 (r_in=52.5).
G0 Y132 X0 F7500
G0 Z18.25 F1200
G0 X360 F7500; Turn 1
G0 X0 F7500; Turn 2

; Normal completion only: finish coating and explicitly command valve closure
M400
BALL_VALVE_CLOSED
; Add measured closing/settling G4 here; currently unmeasured.
G0 Z35 F1200; Lift vertically above Raised pads before homing
G28 Z; Home Z upward to top endstop (Z=47.250)
G28 X Y; Home X and Y at homed Z (Z=47.250)
M400; Complete homing before normal file completion
M220 S100; Restore speed factor to 100%
G0 F1500; Leave a defined base feed for subsequent commands
