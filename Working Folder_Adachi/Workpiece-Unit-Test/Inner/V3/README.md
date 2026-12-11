# Workpiece Unit Test — Inner V3

V1（`Y119.5`）・V2（`Y114.5`）での干渉を受け、V1 から内側へ +5.0 mm（V2 から +10.0 mm）寄せた V3 です。

## 履歴比較（`Y = 0` が外側、`Y = 180` が内側）

| 版 | Y 座標 | 備考 |
|---|---|---|
| V4 E2E | `Y132.0` | 元設定 |
| Inner V1 | `Y119.5` | V4 から外側 −12.5 mm（干渉） |
| Inner V2 | `Y114.5` | V1 から外側 −5.0 mm（干渉） |
| **Inner V3（本テスト）** | **`Y124.5`** | **V1 から内側 +5.0 mm（V2 から内側 +10.0 mm）** |

## ファイル一覧

- 実機用: [`03_workpiece_inner_unit_test_v3_machine.gcode`](./03_workpiece_inner_unit_test_v3_machine.gcode)
- シミュレーション用: [`03_workpiece_inner_unit_test_v3_simulation.gcode`](./03_workpiece_inner_unit_test_v3_simulation.gcode)
- 生成 HTML: [`../../../simulator/output/03_workpiece_inner_unit_test_v3_simulation.html`](../../../simulator/output/03_workpiece_inner_unit_test_v3_simulation.html)
