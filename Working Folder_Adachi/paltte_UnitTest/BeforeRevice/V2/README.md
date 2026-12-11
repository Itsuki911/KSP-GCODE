# Palette Dip Unit Test — BeforeRevice V2（実機テスト動画フィードバック反映版）

[`../01_palette_dip_unit_test_before_revice_machine.gcode`](../01_palette_dip_unit_test_before_revice_machine.gcode) の実機実行動画（2026-12-11）で判明した 2 点のズレを反映した **Dip 単体テスト V2** です。

## V1 → V2 の修正内容

| 項目 | V1（BeforeRevice） | V2（本フォルダ） | 修正理由（実機動画より） |
|---|---|---|---|
| Dip Y 位置 | `Y12.9`（`r = 167.1 mm`） | **`Y5.9`**（`r = 174.1 mm`） | パレット内側端スレスレに当たり外側に余白があったため、**7.0 mm 外側（`Y` を −7 mm）** へ移動 |
| Dip Z 深さ | `Z0.5` | **`Z-4.5`** | 一番下まで届いていなかったため、**さらに 5.0 mm 下（`Z` を −5 mm）** へ延長 |
| 保持・引き上げ | `G4 P2000` → `Z35.0` → `Z47.250` → ホーム復帰 | 同一 | — |

## 実機実行前の確認事項

> [!IMPORTANT]
> `Z = -4.5 mm` を指令するため、実機側の `printer.cfg` で `[stepper_z]` の `position_min` が `-5` 以下（例：[`Working Folder_Adachi/printer.cfg`](../../../printer.cfg) の `position_min: -40`）に設定されている必要があります（`position_min: 0` のままだと Klipper でエラーになります）。

- 最初は **ドライ（オイルなし）**・E-stop に手を添えた状態で、外側壁・底面のクリアランスを確認してください。

## ファイル一覧

- 実機用: [`01_palette_dip_unit_test_before_revice_v2_machine.gcode`](./01_palette_dip_unit_test_before_revice_v2_machine.gcode)
- シミュレーション用: [`01_palette_dip_unit_test_before_revice_v2_simulation.gcode`](./01_palette_dip_unit_test_before_revice_v2_simulation.gcode)
- 生成 HTML: [`../../../simulator/output/01_palette_dip_unit_test_before_revice_v2_simulation.html`](../../../simulator/output/01_palette_dip_unit_test_before_revice_v2_simulation.html)
  - ※ シミュレータ上の CAD パレットは旧仮定位置（`r = 120.5–170.0`, 溝底 `Z = -2.0`）のままなので、実機補正後の `Y5.9 / Z-4.5` は CAD モデル上では接触表示になります（Klipper 軌道警告は 0 件、`T = 23.38 s`）。
