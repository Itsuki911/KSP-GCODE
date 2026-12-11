# Workpiece Unit Test — Raised 2 & Raised 1 V2

V1 の実機確認をもとに、Raised 2 を内側へ +2.0 mm 寄せた V2 です。

## V1 → V2 の変更内容（`Y = 0` が外側、`Y = 180` が内側）

| 部位 | V1 | 本テスト (V2) | V1 からの修正量 |
|---|---|---|---|
| **Raised 2** (`X250..295`, `Z29.25`) | `Y86.0` | **`Y88.0`** | 内側へ `+2.0 mm` |
| **Raised 1** (`X30..95`, `Z29.25`) | `Y82.0` | `Y82.0` | 変更なし |

## ファイル一覧

- 実機用: [`02_workpiece_raised_unit_test_v2_machine.gcode`](./02_workpiece_raised_unit_test_v2_machine.gcode)
- シミュレーション用: [`02_workpiece_raised_unit_test_v2_simulation.gcode`](./02_workpiece_raised_unit_test_v2_simulation.gcode)
- 生成 HTML: [`../../../simulator/output/02_workpiece_raised_unit_test_v2_simulation.html`](../../../simulator/output/02_workpiece_raised_unit_test_v2_simulation.html)
