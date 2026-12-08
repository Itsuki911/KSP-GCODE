# Working Folder — Adachi

This folder contains the independent G-code audit evidence, the revised full-cycle candidate program, and the staged single-motion commissioning test suite. Original files in `gcodes/` and `printer_data/` are untouched.

## Contents

- [`single_motion_tests/`](./single_motion_tests/README.md) — Staged single-motion commissioning G-code suite (**Phases 0–3**, 16 `.gcode` files), safe revisions of legacy single-motion tests (`PaintFile`, `cableChainTest`, `turntableBreakin`), physical pass/fail checklist, and offline validator (`validate_tests.py`). **Start here before running `testPaint.gcode` on hardware.**
- [`simulator/`](./simulator/README.md) — Local OSS simulator combining Klipper `GCodeMove`/`LookAheadQueue` motion planning, cylindrical/polar kinematics, a parametric 3D workpiece model (designed from `Worker-Image.jpeg`), MuJoCo 3D collision/clearance verification & viewer, and interactive Plotly 3D HTML / Matplotlib PNG visualization.
- [`Worker-Image.jpeg`](./Worker-Image.jpeg) — Reference photo of the coated workpiece mounted on the turntable used to design the parametric 3D workpiece model.
- [`testPaint.gcode`](./testPaint.gcode) — Audit-revised full-cycle coating candidate (requires hardware validation of clearances, valve delays, and TMC diagnostics).
- [`testPaint_changes.md`](./testPaint_changes.md) — Summary of audit-driven edits applied to `testPaint.gcode` (Japanese).
- [`audit/`](./audit/README.txt) — Independent audit scripts (`verify.py`, `validate_followup.py`), pre-revision snapshots (`*.before`), and JSON evidence (`evidence.json`, `followup_validation.json`).

- [`testPaint_finalReviced_simulation.gcode`](./testPaint_finalReviced_simulation.gcode) — 新パレットの溝を4往復し、7°の坂を2往復してから塗布します。innerはホルダーを20 mm外側に移し、正転と逆転で1周ずつ塗布します。[シミュレーションを開く](./simulator/output/testPaint_finalReviced_simulation.html)
  - 2026-12-08: 実測寸法をシミュレーションに反映しました。トレイ部分はZを20 mm下げ（溝はZ0で止める）、print部分は20 mm上げています（Z47.250が上限）。詳細とYのずれは [simulator/README.md](./simulator/README.md#実測寸法の反映2026-12-08) を参照してください。
- [`testPaint_finalReviced_machine.gcode`](./testPaint_finalReviced_machine.gcode) — 同じ実行命令を持つ実機用候補。取付位置、Z基準、ローラー接触、干渉、エンドストップ、バルブ動作を実機で確認してから使用してください。
