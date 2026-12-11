# Workpiece Unit Test — Inner V4

干渉ゼロを確認した V3（`Y124.5`, `Z18.25`）に対し、回転数を +1 周増やした（計 3 周）V4 です。

## V3 → V4 の変更内容

- **位置**: `Y124.5`, `Z18.25`（V3 から変更なし）
- **回転**: 2 周（`0 → 360 → 0`）→ **3 周（`0 → 360 → 0 → 360`）**
- **原点復帰**: `G0 Z35.0` → `G0 Y0 F3000` → `G0 X0 F3000` → `G28 Z`

## ファイル一覧

- 実機用: [`03_workpiece_inner_unit_test_v4_machine.gcode`](./03_workpiece_inner_unit_test_v4_machine.gcode)
- シミュレーション用: [`03_workpiece_inner_unit_test_v4_simulation.gcode`](./03_workpiece_inner_unit_test_v4_simulation.gcode)
- 生成 HTML: [`../../../simulator/output/03_workpiece_inner_unit_test_v4_simulation.html`](../../../simulator/output/03_workpiece_inner_unit_test_v4_simulation.html)
