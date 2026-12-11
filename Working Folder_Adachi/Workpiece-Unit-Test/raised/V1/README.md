# Workpiece Unit Test — Raised 2 & Raised 1 V1

V4 の E2E 実機テスト動画（2026-12-11）をもとに、Raised 2 / Raised 1 の Y 座標を外側へ寄せた単体テストです。

## V4 からの修正内容（`Y = 0` が外側、`Y = 180` が内側）

| 部位 | V4 | 本テスト (V1) | 修正内容 |
|---|---|---|---|
| **Raised 2** (`X250..295`, `Z29.25`) | `Y105` | **`Y86.0`** | 外側へ `−19.0 mm` |
| **Raised 1** (`X30..95`, `Z29.25`) | `Y102` | **`Y82.0`** | 外側へ `−20.0 mm` |

終了時は実機確認済みの原点復帰手順（`G0 Z35.0` → `G0 Y0 F3000` → `G0 X0 F3000` → `G28 Z`）を実行します。

## ファイル一覧

- 実機用: [`02_workpiece_raised_unit_test_v1_machine.gcode`](./02_workpiece_raised_unit_test_v1_machine.gcode)
- シミュレーション用: [`02_workpiece_raised_unit_test_v1_simulation.gcode`](./02_workpiece_raised_unit_test_v1_simulation.gcode)
- 生成 HTML: [`../../../simulator/output/02_workpiece_raised_unit_test_v1_simulation.html`](../../../simulator/output/02_workpiece_raised_unit_test_v1_simulation.html)
