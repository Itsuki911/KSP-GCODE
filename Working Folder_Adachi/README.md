# Working Folder — Adachi

This folder contains the independent G-code audit evidence, the revised full-cycle candidate program, and the staged single-motion commissioning test suite. Original files in `gcodes/` and `printer_data/` are untouched.

## Contents

- [`single_motion_tests/`](./single_motion_tests/README.md) — Staged single-motion commissioning G-code suite (**Phases 0–3**, 16 `.gcode` files), safe revisions of legacy single-motion tests (`PaintFile`, `cableChainTest`, `turntableBreakin`), physical pass/fail checklist, and offline validator (`validate_tests.py`). **Start here before running `testPaint.gcode` on hardware.**
- [`simulator/`](./simulator/README.md) — Local OSS simulator combining Klipper `GCodeMove`/`LookAheadQueue` motion planning, cylindrical/polar kinematics, a parametric 3D workpiece model (designed from `Worker-Image.jpeg`), MuJoCo 3D collision/clearance verification & viewer, and interactive Plotly 3D HTML / Matplotlib PNG visualization.
- [`Worker-Image.jpeg`](./Worker-Image.jpeg) — Reference photo of the coated workpiece mounted on the turntable used to design the parametric 3D workpiece model.
- [`testPaint.gcode`](./testPaint.gcode) — Audit-revised full-cycle coating candidate (requires hardware validation of clearances, valve delays, and TMC diagnostics).
- [`testPaint_changes.md`](./testPaint_changes.md) — Summary of audit-driven edits applied to `testPaint.gcode` (Japanese).
- [`audit/`](./audit/README.txt) — Independent audit scripts (`verify.py`, `validate_followup.py`), pre-revision snapshots (`*.before`), and JSON evidence (`evidence.json`, `followup_validation.json`).

- **Full-cycle candidates (`V1/` – `V8/`)**:
  - [`V1/testPaint_finalReviced_simulation.gcode`](./V1/testPaint_finalReviced_simulation.gcode) / [`V1/testPaint_finalReviced_machine.gcode`](./V1/testPaint_finalReviced_machine.gcode) — V1（`c32c342`）。[HTML](./simulator/output/testPaint_finalReviced_simulation.html)
  - [`V2/testPaint_finalReviced_v2_simulation.gcode`](./V2/testPaint_finalReviced_v2_simulation.gcode) / [`V2/testPaint_finalReviced_v2_machine.gcode`](./V2/testPaint_finalReviced_v2_machine.gcode) — V2（20 mm L字ローラー基準）。[HTML](./simulator/output/testPaint_finalReviced_v2_simulation.html)
  - [`V3/testPaint_finalReviced_v3_simulation.gcode`](./V3/testPaint_finalReviced_v3_simulation.gcode) / [`V3/testPaint_finalReviced_v3_machine.gcode`](./V3/testPaint_finalReviced_v3_machine.gcode) — V3（46 mm L字ローラー・ドライ確認版）。[HTML](./simulator/output/testPaint_finalReviced_v3_simulation.html)
  - [`V4/testPaint_finalReviced_v4_simulation.gcode`](./V4/testPaint_finalReviced_v4_simulation.gcode) / [`V4/testPaint_finalReviced_v4_machine.gcode`](./V4/testPaint_finalReviced_v4_machine.gcode) — V4（パレット統合テスト反映版）。[HTML](./simulator/output/testPaint_finalReviced_v4_simulation.html)
  - [`V5/testPaint_finalReviced_v5_simulation.gcode`](./V5/testPaint_finalReviced_v5_simulation.gcode) / [`V5/testPaint_finalReviced_v5_machine.gcode`](./V5/testPaint_finalReviced_v5_machine.gcode) — V5（全 Unit Test 合格版統合）。[HTML](./simulator/output/testPaint_finalReviced_v5_simulation.html)
  - [`V6/testPaint_finalReviced_v6_simulation.gcode`](./V6/testPaint_finalReviced_v6_simulation.gcode) / [`V6/testPaint_finalReviced_v6_machine.gcode`](./V6/testPaint_finalReviced_v6_machine.gcode) — V6（V5 E2E 動画からの微調整版）。[HTML](./simulator/output/testPaint_finalReviced_v6_simulation.html)
  - [`V7/testPaint_finalReviced_v7_simulation.gcode`](./V7/testPaint_finalReviced_v7_simulation.gcode) / [`V7/testPaint_finalReviced_v7_machine.gcode`](./V7/testPaint_finalReviced_v7_machine.gcode) — V7（Raised 2 `Y104.0`・Raised 1 `Y78.0`）。[HTML](./simulator/output/testPaint_finalReviced_v7_simulation.html)
  - [`V8/testPaint_finalReviced_v8_simulation.gcode`](./V8/testPaint_finalReviced_v8_simulation.gcode) / [`V8/testPaint_finalReviced_v8_machine.gcode`](./V8/testPaint_finalReviced_v8_machine.gcode) — **V8（最新）**：V7 ベースで C1–C3 `−1 mm`（`Y65.0 / Y63.0 / Y66.4`）、1番目 Raised `X250` `Y97.0`（−7 mm）、2番目 Raised `X30` `Y85.0`（+7 mm）。[HTML](./simulator/output/testPaint_finalReviced_v8_simulation.html)
- [`dimension_safety_check.md`](./dimension_safety_check.md) — 実測寸法の整合性・安全稼働検証レポート（5つの問題点と実機稼働前チェックリスト）。
