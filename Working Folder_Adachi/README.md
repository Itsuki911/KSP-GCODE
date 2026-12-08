# Working Folder — Adachi

This folder contains the independent G-code audit evidence, the revised full-cycle candidate program, and the staged single-motion commissioning test suite. Original files in `gcodes/` and `printer_data/` are untouched.

## Contents

- [`single_motion_tests/`](./single_motion_tests/README.md) — Staged single-motion commissioning G-code suite (**Phases 0–3**, 16 `.gcode` files), safe revisions of legacy single-motion tests (`PaintFile`, `cableChainTest`, `turntableBreakin`), physical pass/fail checklist, and offline validator (`validate_tests.py`). **Start here before running `testPaint.gcode` on hardware.**
- [`simulator/`](./simulator/README.md) — Local OSS simulator combining Klipper `GCodeMove`/`LookAheadQueue` motion planning, cylindrical/polar kinematics, a parametric 3D workpiece model (designed from `Worker-Image.jpeg`), MuJoCo 3D collision/clearance verification & viewer, and interactive Plotly 3D HTML / Matplotlib PNG visualization.
- [`Worker-Image.jpeg`](./Worker-Image.jpeg) — Reference photo of the coated workpiece mounted on the turntable used to design the parametric 3D workpiece model.
- [`testPaint.gcode`](./testPaint.gcode) — Audit-revised full-cycle coating candidate (requires hardware validation of clearances, valve delays, and TMC diagnostics).
- [`testPaint_changes.md`](./testPaint_changes.md) — Summary of audit-driven edits applied to `testPaint.gcode` (Japanese).
- [`audit/`](./audit/README.txt) — Independent audit scripts (`verify.py`, `validate_followup.py`), pre-revision snapshots (`*.before`), and JSON evidence (`evidence.json`, `followup_validation.json`).

- [`testPaint_finalReviced_simulation.gcode`](./testPaint_finalReviced_simulation.gcode) — 一つ前の版（`c32c342`）。新パレットの溝を4往復し、7°の坂を2往復してから塗布します。innerはホルダーを20 mm外側に移し、正転と逆転で1周ずつ塗布します。[シミュレーションを開く](./simulator/output/testPaint_finalReviced_simulation.html)
- [`testPaint_finalReviced_machine.gcode`](./testPaint_finalReviced_machine.gcode) — 上記一つ前の版と同じ実行命令を持つ実機用候補。取付位置、Z基準、ローラー接触、干渉、エンドストップ、バルブ動作を実機で確認してから使用してください。
- [`testPaint_finalReviced_v2_simulation.gcode`](./testPaint_finalReviced_v2_simulation.gcode) — 2026-12-08 改訂版。実測寸法と先端から内側へ 20 mm 伸びる L 字型ローラーを反映し、トレイ（溝・7°坂）・C1〜C5・Raised 1/2・Inner の全箇所を干渉ゼロ（最小クリアランス +1.00 mm）で塗布するよう Y/Z を合わせた候補。[シミュレーションを開く](./simulator/output/testPaint_finalReviced_v2_simulation.html)
- [`testPaint_finalReviced_v2_machine.gcode`](./testPaint_finalReviced_v2_machine.gcode) — 上記 v2 と同じ実行命令を持つ実機用候補。実機での位置・Z基準・干渉確認後に使用してください。
- [`dimension_safety_check.md`](./dimension_safety_check.md) — 実測寸法の整合性・安全稼働検証レポート（5つの問題点と実機稼働前チェックリスト）。
