# Workpiece Unit Test — Inner V1

V4 の E2E 実機テスト動画（2026-12-11）をもとに、Inner 塗布の Y 座標を外側へ −12.5 mm 寄せた単体テストです。

## V4 からの修正内容（`Y = 0` が外側、`Y = 180` が内側）

| 部位 | V4 | 本テスト (V1) | 修正内容 |
|---|---|---|---|
| **Inner** (`X0 → X360 → X0`, `Z18.25`) | `Y132` | **`Y119.5`** | 外側へ `−12.5 mm` |

終了時は実機確認済みの原点復帰手順（`G0 Z35.0` → `G0 Y0 F3000` → `G0 X0 F3000` → `G28 Z`）を実行します。

## ファイル一覧

- 実機用: [`03_workpiece_inner_unit_test_v1_machine.gcode`](./03_workpiece_inner_unit_test_v1_machine.gcode)
- シミュレーション用: [`03_workpiece_inner_unit_test_v1_simulation.gcode`](./03_workpiece_inner_unit_test_v1_simulation.gcode)
- 生成 HTML: [`../../../simulator/output/03_workpiece_inner_unit_test_v1_simulation.html`](../../../simulator/output/03_workpiece_inner_unit_test_v1_simulation.html)
