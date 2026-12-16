# Full-Cycle Candidate V15

`V14` から Dip の繰り返し回数を **6 回** に増やし、Wipe の往復を **2 回** に減らしたバージョンです。

## 変更点（V14 → V15）

| セクション | V14 | V15 |
|---|---|---|
| **Part 1 (Dip / NewRotationMethod)** | 4 サイクル | **6 サイクル**（1〜5 回目は `X283.0` へ復帰、6 回目は `X264.6 Z30.0` で終了） |
| **Part 2 (Flat Wipe)** | 3 サイクル（`Y10.9, Z6.80`） | **2 サイクル**（`Y10.9, Z6.80`） |
| **Part 3〜6（C1〜C5 / Raised / Inner / 原点復帰）** | V13 / V14 と同一 | **変更なし（V14 と完全一致）** |

## ファイル一覧

- 実機用: `testPaint_finalReviced_v15_machine.gcode`
- シミュレーション用: `testPaint_finalReviced_v15_simulation.gcode`
