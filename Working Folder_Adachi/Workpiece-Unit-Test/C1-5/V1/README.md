# Workpiece Unit Test — C1〜C5 V1

V4 の E2E 実機テスト動画（2026-12-11）の観察結果をもとに、C1〜C5 の Y 座標を調整した単体テストです。

## V4 からの修正内容（`Y = 0` が外側、`Y = 180` が中心）

| 部位 | V4 | 本テスト (V1) | 修正量 |
|---|---|---|---|
| **C1** | `Y54` | **`Y56.0`** | 内側へ `+2.0 mm` |
| **C2** | `Y54` | **`Y55.0`** | 内側へ `+1.0 mm` |
| **C3** | `Y70` | **`Y61.4`** | 外側へ `-8.6 mm` |
| **C4** | `Y74` | **`Y65.4`** | 外側へ `-8.6 mm` |
| **C5** | `Y74` | **`Y65.4`** | 外側へ `-8.6 mm` |

終了時は実機確認済みの原点復帰手順（`G0 Z35.0` → `G0 Y0 F3000` → `G0 X0 F3000` → `G28 Z`）を実行します。

## ファイル一覧

- 実機用: [`01_workpiece_c1_c5_unit_test_v1_machine.gcode`](./01_workpiece_c1_c5_unit_test_v1_machine.gcode)
- シミュレーション用: [`01_workpiece_c1_c5_unit_test_v1_simulation.gcode`](./01_workpiece_c1_c5_unit_test_v1_simulation.gcode)
- 生成 HTML: [`../../simulator/output/01_workpiece_c1_c5_unit_test_v1_simulation.html`](../../simulator/output/01_workpiece_c1_c5_unit_test_v1_simulation.html)
