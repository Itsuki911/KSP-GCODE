# Workpiece Unit Test — Inner V2

V1（`Y119.5`）の実機確認をもとに、外側へ −5.0 mm 寄せた V2 です。

## V1 → V2 の変更内容（`Y = 0` が外側、`Y = 180` が内側）

| 部位 | V1 | 本テスト (V2) | V1 からの修正量 |
|---|---|---|---|
| **Inner** (`X0 → X360 → X0`, `Z18.25`) | `Y119.5` | **`Y114.5`** | 外側へ `−5.0 mm` |

終了時は実機確認済みの原点復帰手順（`G0 Z35.0` → `G0 Y0 F3000` → `G0 X0 F3000` → `G28 Z`）を実行します。

## ファイル一覧

- 実機用: [`03_workpiece_inner_unit_test_v2_machine.gcode`](./03_workpiece_inner_unit_test_v2_machine.gcode)
- シミュレーション用: [`03_workpiece_inner_unit_test_v2_simulation.gcode`](./03_workpiece_inner_unit_test_v2_simulation.gcode)
- 生成 HTML: [`../../../simulator/output/03_workpiece_inner_unit_test_v2_simulation.html`](../../../simulator/output/03_workpiece_inner_unit_test_v2_simulation.html)
