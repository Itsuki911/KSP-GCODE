# Palette Component Unit & Integration Tests (`Working Folder_Adachi/paltte_UnitTest`)

パレット部の動作（オイル槽への浸漬・7°スロープでの余剰オイル落とし）を単体で検証し、両方が通った後に結合テストへ進むための G-code とシミュレーション一式です。

## マシン側の構成変更

1. **パレット槽（トラフ）の深さを +3.5 cm（+35 mm）延長**
   - 従来モデル（`newpallet`）：溝底 `Z = -2.0 mm`（背面 `-7.0 mm`）、7°坂入口 `Z ≈ 12.8 mm`、側壁上端 `Z = 23.0 mm`
   - 新構成（`newpallet_deep35`）：溝底 `Z = -37.0 mm`（背面 `-42.0 mm`）へ **35 mm 深く延長**（7°坂・側壁上端の高さは維持）
2. **オイル充填量**
   - 槽全体の深さ（約 50 mm）の約半分（深さ約 25 mm、液面 `Z ≈ -12.0 mm`）までオイルを充填します。
   - 直径 20 mm の L 字ローラーを `Z = -35.0 mm`（底面クリアランス `+2.0 mm`）まで降ろすと、ローラー上端は `Z = -15.0 mm` となり、ローラー全体がオイルに完全に浸漬します（必要に応じて液面を調整してください）。
3. **Klipper `printer.cfg` の Z 軸下限設定**
   - [`../printer.cfg`](../printer.cfg) の `[stepper_z]` を `position_min: -40`（従来 `0`）に変更しています。
   - **実機実行前に必ず Z 軸の物理的な下限ストロークが `Z = -35.0 mm` まで干渉・底突きなく到達することを確認してください。**
4. **L 字ローラー縦軸のクリアランス注意点**
   - 46 mm 幅ローラー（`Y = 12.9 mm`、ローラー範囲 `r = 121.1–167.1 mm`）と縦軸シャフト（`r = 167.1 mm`）が `Z = -35.0 mm` まで潜るため、縦軸はパレット外縁（`Z = +23.0 mm`）まで約 60 mm のスリムなクリアランスが必要です。
   - また溝の内幅は約 49.5 mm（`r = 120.5–170.0 mm`）であり、46 mm ローラー＋縦軸の半径方向余裕が片側約 0.25〜0.6 mm と非常に狭いため、実機では必ずドライ状態で低速確認してください（パレット再製作時に溝幅を数 mm 広げると安全余裕が増します）。

---

## テスト一覧と実施順序

必ず **① → ② → ③** の順で、最初は **オイルなし（ドライ）** で物理 E-stop に手を添えて確認してください。

| 順序 | 実機用 G-code | シミュレーション用 G-code | 内容 | MuJoCo 検証結果 |
| --- | --- | --- | --- | --- |
| **① 単体テスト 1（V1）** | [`V1/01_palette_dip_unit_test_machine.gcode`](./V1/01_palette_dip_unit_test_machine.gcode) | [`V1/01_palette_dip_unit_test_simulation.gcode`](./V1/01_palette_dip_unit_test_simulation.gcode) | 槽中央（`X283.0 Y12.9`）で真下へ降下（`Z-35.0`、2秒保持）し、真上へ引き上げ | 衝突 0 件 / 警告 0 件 (`T=29.63s`) |
| **② 単体テスト 2（V1）** | [`V1/02_palette_ramp_wipe_unit_test_machine.gcode`](./V1/02_palette_ramp_wipe_unit_test_machine.gcode) | [`V1/02_palette_ramp_wipe_unit_test_simulation.gcode`](./V1/02_palette_ramp_wipe_unit_test_simulation.gcode) | 7°スロープ右端（`X268.0 Z14.80`）の底辺から開始し、坂を上る（`X249.0 Z21.50`）→ 上昇（`Z35.0`）→ 右へ戻る（`X268.0`）→ 降下（`Z14.80`）を **1 回のみ** 実施 | 衝突 0 件 / 意図的 XZ 警告 3 件 (`T=20.04s`) |
| **② 単体テスト 2（V2）** | [`V2/02_palette_ramp_wipe_unit_test_v2_machine.gcode`](./V2/02_palette_ramp_wipe_unit_test_v2_machine.gcode) | [`V2/02_palette_ramp_wipe_unit_test_v2_simulation.gcode`](./V2/02_palette_ramp_wipe_unit_test_v2_simulation.gcode) | 実機動画反映：`Y5.9`（7 mm 外側）・`Z9.80–16.50`（5 mm 下げ）・終了時 `Z35.0 → Y0 → X0 → G28 Z` | 意図的 XZ 警告 3 件（詳細は [`V2/README.md`](./V2/README.md)） |
| **③ 結合テスト（V1）** | [`V1/03_palette_integration_test_machine.gcode`](./V1/03_palette_integration_test_machine.gcode) | [`V1/03_palette_integration_test_simulation.gcode`](./V1/03_palette_integration_test_simulation.gcode) | ①の浸漬（`Z-35.0`）後に仕切りを越え、②の余剰オイル落としループを **3 回（暫定）** 繰り返す | 衝突 0 件 / 意図的 XZ 警告 9 件 (`T=41.90s`) |

## シミュレーション再実行コマンド

```bash
uv run --with mujoco --with matplotlib --with numpy python "Working Folder_Adachi/simulator/run_sim.py" \
  "Working Folder_Adachi/paltte_UnitTest/01_palette_dip_unit_test_simulation.gcode" \
  --config "Working Folder_Adachi/printer.cfg" --dt 0.01 --no-png --no-csv
```
