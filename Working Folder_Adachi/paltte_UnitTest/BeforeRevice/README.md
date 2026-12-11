# Palette Dip Unit Test — BeforeRevice (`newpallet` 従来縦寸法版)

パレット槽を +3.5 cm（+35 mm）深く延長する**前**の縦寸法（`PALETTE_MODEL: newpallet`、一連動作の完全 G-code `v1/v2` で想定していた溝底 `Z = -2.0 mm`・側壁上端 `Z = +23.0 mm`）に対する、**① Dip（浸漬）単体テスト**です。

## 親フォルダ（+35 mm 延長版）との違い

| 項目 | BeforeRevice（本フォルダ） | 延長版（`../01_palette_dip_unit_test_*`） |
|---|---|---|
| パレットモデル | `newpallet`（延長前・Current version） | `newpallet_deep35`（+35 mm 延長後） |
| 溝底 Z | `Z = -2.0 mm`（背面 `-7.0 mm`） | `Z = -37.0 mm`（背面 `-42.0 mm`） |
| Dip 位置（X / Y） | `X283.0 Y12.9`（46 mm L 字ローラー `r = 121.1–167.1 mm`） | 同一 |
| Dip 目標 Z | **`Z = 0.5 mm`**（溝底から `+2.5 mm`、`v2` 溝高さと一致、`position_min: 0` で動作可能） | `Z = -35.0 mm`（要 `position_min: -40`） |
| 保持・引き上げ | `G4 P2000` → `Z35.0` → `Z47.250` → ホーム復帰 | 同一 |
| MuJoCo 検証結果 | 衝突 0 件 / 警告 0 件（`T = 22.53 s`、`bed = +0.50 mm`） | 衝突 0 件 / 警告 0 件（`T = 29.63 s`） |

## ファイル一覧

- **① Dip 単体テスト（`Z = 0.5 mm`）**
  - 実機用: [`01_palette_dip_unit_test_before_revice_machine.gcode`](./01_palette_dip_unit_test_before_revice_machine.gcode)
  - シミュレーション用: [`01_palette_dip_unit_test_before_revice_simulation.gcode`](./01_palette_dip_unit_test_before_revice_simulation.gcode)
  - 生成 HTML: [`../../simulator/output/01_palette_dip_unit_test_before_revice_simulation.html`](../../simulator/output/01_palette_dip_unit_test_before_revice_simulation.html)
- **③ 結合テスト（Dip `Z = 0.5 mm` → 仕切り越え `Z = 35.0 mm` → 7°坂ワイプ 3 回）**
  - 実機用: [`03_palette_integration_test_before_revice_machine.gcode`](./03_palette_integration_test_before_revice_machine.gcode)
  - シミュレーション用: [`03_palette_integration_test_before_revice_simulation.gcode`](./03_palette_integration_test_before_revice_simulation.gcode)
  - 生成 HTML: [`../../simulator/output/03_palette_integration_test_before_revice_simulation.html`](../../simulator/output/03_palette_integration_test_before_revice_simulation.html)
  - MuJoCo 検証結果: 衝突 0 件 / 意図的 XZ 警告 9 件（`T = 34.80 s`、`bed = +0.50 mm`）
