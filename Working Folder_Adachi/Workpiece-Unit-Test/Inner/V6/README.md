# Workpiece Unit Test — Inner V6

V3（`Y124.5`, `Z18.25`）から高さ（Klipper Z 軸）を **+1.0 mm 上げた（`Z19.25`）** V6 です。

## V3 → V6 の変更内容
- **高さ（Z）**: `Z18.25` → **`Z19.25`**（+1.0 mm）
- **Y / 回転**: `Y124.5`、`X0 → X360 → X0`（V3 と同一）
- **原点復帰**: `G0 Z35.0` → `G0 Y0 F3000` → `G0 X0 F3000` → `G28 Z`

## ファイル一覧
- 実機用: [`03_workpiece_inner_unit_test_v6_machine.gcode`](./03_workpiece_inner_unit_test_v6_machine.gcode)
- シミュレーション用: [`03_workpiece_inner_unit_test_v6_simulation.gcode`](./03_workpiece_inner_unit_test_v6_simulation.gcode)
- 生成 HTML: [`../../../simulator/output/03_workpiece_inner_unit_test_v6_simulation.html`](../../../simulator/output/03_workpiece_inner_unit_test_v6_simulation.html)
