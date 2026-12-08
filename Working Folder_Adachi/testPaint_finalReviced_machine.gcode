; MACHINE CANDIDATE - VALIDATION REQUIRED BEFORE ANY HARDWARE EXECUTION.
; Verify palette alignment, Z datum, roller contact and clearances on the machine.
; Confirm homing, endstops, valve timing and liquid isolation before wet use.
; X is turntable degrees, Y/Z are mm. All positions use zero G-code offsets.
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
; Drawing units interpreted as mm: overall 143.2, trough ~51, ribbed ramp 68.2.
; Nominal setup: palette at X268 with +42 mm radial shift, base at Z13.
; Stroke centerline Y5 (r175 with Y center=180); turn inside the CAD boundaries.
; Groove span 10 degrees (~30.5 mm arc), level working Z19.
G0 X276.5 F7500
G0 Y5 F7500
G0 Z19 F1200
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
; Lift over the partition to the ribbed ramp with the valve closed.
G0 Z47.250 F1200
G0 X268 F1500
G0 Z34.54 F1200

; Ramp: 2 round trips, ascending as X decreases.
; Horizontal run = 175*sin(19 deg) = 56.97 mm along the ramp direction.
; Z(X) = 34.54 + 175*sin(268-X)*tan(7 deg), sampled along the arc.
G0 X262 Z36.7860 F1500
G0 X256 Z39.0075 F1500
G0 X249 Z41.5356 F1500
G0 X256 Z39.0075 F1500
G0 X262 Z36.7860 F1500
G0 X268 Z34.5400 F1500
G0 X262 Z36.7860 F1500
G0 X256 Z39.0075 F1500
G0 X249 Z41.5356 F1500
G0 X256 Z39.0075 F1500
G0 X262 Z36.7860 F1500
G0 X268 Z34.5400 F1500
M400
G0 Z47.250 F1200; Clear the palette before traveling to the first print

; Travel/coating: requested 125 planner units/s, subject to runtime limits

; Circle 1 Rev 1-2
G0 X39 Y35 F7500; Approach Circle 1 at palette clearance height
G0 Y45 F7500; Complete radial approach before descending
G0 Z6 F1200; Descend vertically to working height
G0 X55 F7500;
G0 X39 F7500;
G0 Z11 F1200; Lift vertically before rotating to Circle 2

; Circle 2 Rev 1
G0 X80 F7500; Rotate at proposed travel Z
G0 Z6 F1200; Descend vertically
G0 X96 F7500;
G0 X80 F7500;
G0 Z11 F1200; Lift vertically before rotating to Circle 3

; Circle 3 Rev 1-2
G0 X122 F7500; Rotate at proposed travel Z
G0 Z6 F1200; Descend vertically
G0 X138 F7500;
G0 X122 F7500;
G0 Z11 F1200; Lift vertically before moving to Circle 4

; Circle 4 Rev 1
G0 X217 Y47 F7500; Rotate and shift Y at proposed travel Z
G0 Z6 F1200; Descend vertically
G0 X236 F7500;
G0 X217 F7500;
G0 Z47.250 F1200; Clear the new palette before rotating to Circle 5

; Circle 5 Rev 1
G0 X301 F7500; Rotate above the palette
G0 Z6 F1200; Descend vertically
G0 X317 F7500;
G0 X301 F7500;
G0 Z25 F1200; Lift to Z25 before moving to Raised Section 2

; Raised Section 2 Rev 1
G0 Y77 X250 F7500; Move to Raised Section 2 XY at Z25
G0 Z16 F1200; Descend vertically
G0 X295 F7500;
G0 X250 F7500;
G0 X295 F7500;
G0 Z21 F1200; Lift vertically before rotating to Raised Section 1

; Raised Section 1 Rev 1
G0 X30 F7500; Rotate at Z21
G0 Z16 F1200; Descend vertically
G0 X95 F7500;
G0 X30 F7500;
G0 X95 F7500;
G0 Z24 F1200; Lift to proposed travel height before moving to Inner Circle

; Inner coating: two full turns, one in each direction within the 0..360 X limit.
; Move the holder 20 mm outward from Y131 to Y111 (r69 for a Y180 center).
G0 Y111 X0 F7500
G0 Z8 F1200
G0 X360 F7500; Turn 1
G0 X0 F7500; Turn 2

; Normal completion only: finish coating and explicitly command valve closure
M400
BALL_VALVE_CLOSED
; Add measured closing/settling G4 here; currently unmeasured.
; End-of-cycle return removes the former Z53 command; clearance remains unverified.
G0 Z33 F1200; Lift vertically to proposed Z33
G28 Z; Home Z upward to top endstop (Z=47.250)
G28 X Y; Home X and Y at homed Z (Z=47.250)
M400; Complete homing before normal file completion
M220 S100; Restore speed factor to 100%
G0 F1500; Leave a defined base feed for subsequent commands
