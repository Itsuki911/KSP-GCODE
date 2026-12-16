# Full-Cycle Candidate V17

`V16` から Dip の繰り返し回数を **7 回** に増やし、Wipe 高さをさらに **2 mm 下げ（`Z5.80` → `Z3.80`）** にしたバージョンです。

## 変更点（V16 → V17）

| セクション | V16 | V17 |
|---|---|---|
| **Part 1 (Dip / NewRotationMethod)** | 6 サイクル | **7 サイクル**（1〜6 回目は `X283.0` へ復帰、7 回目は `X264.6 Z30.0` で終了） |
| **Part 2 (Flat Wipe)** | 3 サイクル（`Y10.9, Z5.80`） | **3 サイクル、`Z3.80`**（`-2.0 mm` 下げ） |
| **Part 3〜6（C1〜C5 / Raised / Inner / 原点復帰）** | V16 と同一 | 変更なし |

## ファイル一覧

- 実機用: `testPaint_finalReviced_v17_machine.gcode`
- シミュレーション用: `testPaint_finalReviced_v17_simulation.gcode`
