# Full-Cycle Candidate V16

`V15` から Raised 2（`X30..95`）を内側へ `+1.0 mm` 寄せ、Wipe を **3 回・1 mm 下げ（`Z5.80`）** に調整したバージョンです。

## 変更点（V15 → V16）

| セクション | V15 | V16 |
|---|---|---|
| **Part 1 (Dip / NewRotationMethod)** | 6 サイクル | 変更なし（6 サイクル） |
| **Part 2 (Flat Wipe)** | 2 サイクル（`Y10.9, Z6.80`） | **3 サイクル、`Z5.80`**（`-1.0 mm` 下げ） |
| **Part 4 (2nd Raised / `X30..95`)** | `Y86.0, Z27.25` | **`Y87.0, Z27.25`**（内側へ `+1.0 mm`） |
| **その他（C1〜C5 / 1st Raised / Inner / 原点復帰）** | V15 と同一 | 変更なし |

## ファイル一覧

- 実機用: `testPaint_finalReviced_v16_machine.gcode`
- シミュレーション用: `testPaint_finalReviced_v16_simulation.gcode`
