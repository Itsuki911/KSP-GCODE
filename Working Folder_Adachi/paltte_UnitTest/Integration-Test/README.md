# Palette Integration Test（実機合格済み単体テスト統合版）

実機で成功を確認した 2 つの単体テストをそのまま統合したパレット結合テストです。

## ベースとした実機合格済み単体テスト

1. **Dip 単体テスト**: [`../BeforeRevice/V3/01_palette_dip_unit_test_before_revice_v3_machine.gcode`](../BeforeRevice/V3/01_palette_dip_unit_test_before_revice_v3_machine.gcode)
   - `X283.0 Y5.9`、`Z-4.5`（2 秒保持）→ `Z35.0` へ引き上げ
2. **7° 坂ワイプ単体テスト**: [`../V2/02_palette_ramp_wipe_unit_test_v2_machine.gcode`](../V2/02_palette_ramp_wipe_unit_test_v2_machine.gcode)
   - `X268.0 Y5.9`、`Z9.80 → X262.0 Z11.95 → X256.0 Z14.08 → X249.0 Z16.50 → Z35.0 → X268.0 → Z9.80` を **3 回（暫定）** 繰り返し
3. **原点復帰（両単体テストで検証済み）**:
   - 安全高さ `Z35.0` で `G0 Y0 F3000` → `G0 X0 F3000` → `G28 Z`

## ファイル一覧

- 実機用: [`03_palette_integration_test_verified_machine.gcode`](./03_palette_integration_test_verified_machine.gcode)
- シミュレーション用: [`03_palette_integration_test_verified_simulation.gcode`](./03_palette_integration_test_verified_simulation.gcode)
- 生成 HTML: [`../../simulator/output/03_palette_integration_test_verified_simulation.html`](../../simulator/output/03_palette_integration_test_verified_simulation.html)
