# Palette Unit Tests — V3（傾斜なしフラット Wipe 版）

[`../V2/02_palette_ramp_wipe_unit_test_v2_machine.gcode`](../V2/02_palette_ramp_wipe_unit_test_v2_machine.gcode) で 7° 傾斜計算により途中で浮きが発生したため、傾斜を入れず **開始座標の `Z9.80`（および `Y5.9`）を一定のまま `X268.0 → X249.0` を水平ワイプ** する V3 です。

## V2 → V3 の変更内容

| 項目 | V2 | V3 |
|---|---|---|
| Wipe 動作（`X268.0 → X249.0`） | 7° 傾斜あり（`Z9.80 → 11.95 → 14.08 → 16.50`） | **傾斜なし・高さ一定（`Z9.80` のまま水平移動）** |
| Y 座標 | `Y5.9` 一定 | `Y5.9` 一定（変更なし） |
| 1 サイクル動作・原点復帰 | `Z35.0` → `X268.0` → `Z9.80` → `Z35.0` → `Y0` → `X0` → `G28 Z` | 同一 |

## ファイル一覧

- 実機用: [`02_palette_ramp_wipe_unit_test_v3_machine.gcode`](./02_palette_ramp_wipe_unit_test_v3_machine.gcode)
- シミュレーション用: [`02_palette_ramp_wipe_unit_test_v3_simulation.gcode`](./02_palette_ramp_wipe_unit_test_v3_simulation.gcode)
- 生成 HTML: [`../../simulator/output/02_palette_ramp_wipe_unit_test_v3_simulation.html`](../../simulator/output/02_palette_ramp_wipe_unit_test_v3_simulation.html)
