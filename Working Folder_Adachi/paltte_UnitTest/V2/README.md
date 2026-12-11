# Palette Unit Tests — V2（実機動画フィードバック反映版）

[`../V1/02_palette_ramp_wipe_unit_test_machine.gcode`](../V1/02_palette_ramp_wipe_unit_test_machine.gcode) の実機実行動画（2026-12-11）で判明した 3 点の修正を反映した **Ramp Wipe 単体テスト V2** です。

## V1 → V2 の修正内容（02 Ramp Wipe）

| 項目 | V1 | V2 | 修正理由 |
|---|---|---|---|
| Y 位置 | `Y12.9` | **`Y5.9`** | 右側（パレット内側）へ寄っていたため、Dip V2/V3 と同じく **7.0 mm 外側（−7 mm）** へ修正 |
| 坂 Z 高さ | `Z14.80 → 16.95 → 19.08 → 21.50` | **`Z9.80 → 11.95 → 14.08 → 16.50`** | 表面についていなかったため、**全点を 5.0 mm 下（−5 mm）** へ修正（すべて正の Z 値） |
| 終了時の原点復帰 | `G0 Z47.250` → `G28 Z` → `G28 X Y` | **`G0 Z35.0` → `G0 Y0` → `G0 X0` → `G28 Z`** | V1 で X/Y が原点へ戻らなかった不具合を、Dip V3 と同じ手順で修正 |

## ファイル一覧

- 実機用: [`02_palette_ramp_wipe_unit_test_v2_machine.gcode`](./02_palette_ramp_wipe_unit_test_v2_machine.gcode)
- シミュレーション用: [`02_palette_ramp_wipe_unit_test_v2_simulation.gcode`](./02_palette_ramp_wipe_unit_test_v2_simulation.gcode)
- 生成 HTML: [`../../simulator/output/02_palette_ramp_wipe_unit_test_v2_simulation.html`](../../simulator/output/02_palette_ramp_wipe_unit_test_v2_simulation.html)
