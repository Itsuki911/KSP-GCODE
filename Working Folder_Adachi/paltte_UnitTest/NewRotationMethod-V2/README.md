# Palette Unit Test — NewRotationMethod V2 (Repeat 3 times)

`NewRotationMethod-V1`（1 サイクル）と同じ軌道を **3 回繰り返し（Repeat 3 times）** に拡張した V2 です。

## 1. 軌道（4 ステップ閉ループ × 3 サイクル）

| Step | 動作 | 座標（V13 基準 `Y10.9`） | 速度 |
|---|---|---|---|
| 1 | 垂直降下（Dip） | `X283.0, Z30.0 → Z-7.5` | `F600` |
| 2 | 溝底を左へ水平移動（傾斜壁下端まで） | `X283.0 → X277.0`（`Z-7.5` 維持） | `F1200` |
| 3 | 傾斜壁に沿って斜め上昇（`X+Z` 同時移動） | `X277.0, Z-7.5 → X264.6, Z30.0` | `F900` |
| 4 | 上空を右へ水平移動（Step 1 開始位置へ復帰） | `X264.6 → X283.0`（`Z30.0` 維持） | `F1500` |

3 サイクル完了後、検証済みの原点復帰（`Z35.0 → Y0 → X0 → BALL_VALVE_CLOSED → G28 Z`）を実行します。

## 2. ファイル一覧

- 実機用: `01_palette_new_rotation_method_v2_machine.gcode`
- シミュレーション用: `01_palette_new_rotation_method_v2_simulation.gcode`
