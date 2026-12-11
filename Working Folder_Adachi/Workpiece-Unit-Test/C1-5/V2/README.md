# Workpiece Unit Test — C1〜C5 V2

V1 の実機確認をもとに、C1・C2 をさらに内側へ寄せた V2 です。

## V1 → V2 の修正内容（`Y = 0` が外側、`Y = 180` が内側）

| 部位 | V1 | 本テスト (V2) | V1 からの修正量 |
|---|---|---|---|
| **C1** | `Y56.0` | **`Y58.0`** | さらに内側へ `+2.0 mm` |
| **C2** | `Y55.0` | **`Y58.0`** | さらに内側へ `+3.0 mm` |
| **C3** | `Y61.4` | `Y61.4` | 変更なし |
| **C4** | `Y65.4` | `Y65.4` | 変更なし |
| **C5** | `Y65.4` | `Y65.4` | 変更なし |

## ファイル一覧

- 実機用: [`01_workpiece_c1_c5_unit_test_v2_machine.gcode`](./01_workpiece_c1_c5_unit_test_v2_machine.gcode)
- シミュレーション用: [`01_workpiece_c1_c5_unit_test_v2_simulation.gcode`](./01_workpiece_c1_c5_unit_test_v2_simulation.gcode)
- 生成 HTML: [`../../simulator/output/01_workpiece_c1_c5_unit_test_v2_simulation.html`](../../simulator/output/01_workpiece_c1_c5_unit_test_v2_simulation.html)
