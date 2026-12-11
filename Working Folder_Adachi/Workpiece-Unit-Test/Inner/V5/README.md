# Workpiece Unit Test — Inner V5

V3（`Y124.5`, `Z18.25`）をベースに、1 回転ごとに **+20 mm 上昇（`Z38.25`）→ 再降下（`Z18.25`）→ 1 回転** を 2 回繰り返す（計 3 回転・再着座 2 回）V5 です。

## 動作フロー
1. `X0 Y124.5` → `Z18.25` → **1 回転目**（`X0 → X360`）
2. **1 回目の再着座＋回転**: `Z38.25`（+2 cm）→ `Z18.25` → **2 回転目**（`X360 → X0`）
3. **2 回目の再着座＋回転**: `Z38.25`（+2 cm）→ `Z18.25` → **3 回転目**（`X0 → X360`）
4. **原点復帰**: `Z38.25` → `G0 Y0 F3000` → `G0 X0 F3000` → `G28 Z`

## ファイル一覧
- 実機用: [`03_workpiece_inner_unit_test_v5_machine.gcode`](./03_workpiece_inner_unit_test_v5_machine.gcode)
- シミュレーション用: [`03_workpiece_inner_unit_test_v5_simulation.gcode`](./03_workpiece_inner_unit_test_v5_simulation.gcode)
- 生成 HTML: [`../../../simulator/output/03_workpiece_inner_unit_test_v5_simulation.html`](../../../simulator/output/03_workpiece_inner_unit_test_v5_simulation.html)
