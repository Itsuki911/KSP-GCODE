# Full-Cycle Candidate V14

`V13` に `NewRotationMethod-V3`（4 サイクルの回転 Dip 軌道）を統合したバージョンです。

## 変更点（V13 → V14）

| セクション | V13 | V14 |
|---|---|---|
| **Part 1 (Dip)** | 垂直 Dip 1 回（`X283.0 Y10.9 Z-7.5`, 2s 待機） | **`NewRotationMethod-V3`（4 サイクル）**: `X283.0 Z30.0 → Z-7.5 → X277.0 → X264.6 Z30.0`（1〜3 回目は `X283.0` へ復帰、4 回目は `X264.6 Z30.0` で終了） |
| **Dip → Wipe 遷移** | `Z-7.5 → Z35.0 → X268.0 Y10.9 → Z6.80` | `X264.6 Z30.0 → Z35.0 → X268.0 Y10.9 → Z6.80`（4 回目斜め上昇後にそのまま安全高さへ退避し Wipe 開始点へ移動） |
| **Part 2 (Flat Wipe x3)** | `Y10.9, Z6.80` 水平 3 回 | **変更なし（V13 と完全一致）** |
| **Part 3 (C1..C5)** | V13 座標 | **変更なし（V13 と完全一致）** |
| **Part 4 (Raised 2 & 1)** | V13 座標 | **変更なし（V13 と完全一致）** |
| **Part 5 (Inner Ring)** | V13 座標 | **変更なし（V13 と完全一致）** |
| **Part 6 (Origin Return)** | `Z35.0 → Y0 → X0 → G28 Z` | **変更なし（V13 と完全一致）** |

## ファイル一覧

- 実機用: `testPaint_finalReviced_v14_machine.gcode`
- シミュレーション用: `testPaint_finalReviced_v14_simulation.gcode`
