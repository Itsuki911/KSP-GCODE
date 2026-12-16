# Palette Unit Test — NewRotationMethod-V1（1 サイクル）

現行パレット（`newpallet`）の傾斜仕切り壁に沿ってローラーを斜めに引き上げる新軌道（1 → 2 → 3 → 4 の 4 ステップ閉ループ、V1 は **1 回**）の単体テストです。

## 画像・CAD・V13 座標からの計算根拠

1. **V13 実機基準座標**（[`../../V13/testPaint_finalReviced_v13_machine.gcode`](../../V13/testPaint_finalReviced_v13_machine.gcode)）：
   - トレイ中央 Y：`Y10.9`（46 mm L 字ローラー中心半径 `r_mid = 146.1 mm`、円弧換算 `2.55 mm/deg`）
   - 溝底 Dip：`X283.0`, `Z-7.5`
   - 坂入口（Wipe 開始）：`X268.0`, `Z6.80`（溝底からの高低差 `14.30 mm`）
2. **仕切り斜面の寸法（画像 2・3 および `newpallet.stl`）**：
   - 画像計測：斜面長さ `~28.3 mm`、水平距離 `~17.3 mm`、垂直高さ `~21.6 mm`（傾斜角 $\arctan(21.6 / 17.3) \approx 51.3°$）
   - `newpallet.stl` 実測（`r = 146.1 mm`）：溝底終端 `X = 274.8°`、斜面勾配 **`3.03 mm/deg`**（傾斜角 `50.0°`）
3. **直径 20 mm ローラー（半径 `R = 10 mm`）のコーナー接触計算**：
   - 溝底と 50° 斜面の両方に接するローラー中心のオフセット：$R \tan(25.5°) \approx 4.77\text{ mm} \approx 1.9°$
   - よって Step 2 の停止位置は $274.8° + 1.9° \approx \mathbf{X277.0}$
4. **Step 3 の斜め引き上げ計算（`Z-7.5 → Z30.0`、上昇量 `+37.5 mm`）**：
   - 勾配 `3.03 mm/deg` に沿った X 移動量：$\Delta X = -37.5 / 3.03 = -12.4°$
   - 到達点：$277.0 - 12.4 = \mathbf{X264.6}$, **`Z30.0`**（パレット縁 `Z23` より上まで引き上げ）

## 動作ステップ（1 → 2 → 3 → 4 × 1 回）

| Step | 動作 | コマンド |
|---|---|---|
| 準備 | 開始上空へ移動 | `G0 X283.0 Y10.9 F3000` → `G0 Z30.0 F1200` |
| **1 (↓)** | 溝底へ垂直降下 | `G0 Z-7.5 F600` |
| **2 (←)** | 溝底を水平移動して斜面手前へ | `G0 X277.0 F1200` |
| **3 (↖)** | 斜面に沿って X+Z 同時斜め上昇 | `G0 X264.6 Z30.0 F900` |
| **4 (→)** | 上空 `Z30.0` で開始 X へ水平復帰 | `G0 X283.0 F1500` |
| 終了 | 実機検証済みの原点復帰 | `G0 Z35.0` → `G0 Y0` → `G0 X0` → `G28 Z` |

## ファイル一覧

- 実機用: [`01_palette_new_rotation_method_v1_machine.gcode`](./01_palette_new_rotation_method_v1_machine.gcode)
- シミュレーション用: [`01_palette_new_rotation_method_v1_simulation.gcode`](./01_palette_new_rotation_method_v1_simulation.gcode)
- 生成 HTML: [`../../simulator/output/01_palette_new_rotation_method_v1_simulation.html`](../../simulator/output/01_palette_new_rotation_method_v1_simulation.html)
