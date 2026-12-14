# Full-Cycle Candidate — V8（V7 ベース・Raised 番号整理＆C1〜C3 1 mm 補正版）

[`../V7/`](../V7/README.md) をベースに、実行順と G-code 名の取り違えを整理したうえで Raised 2 箇所および C1〜C3 を補正した **V8** です。

## V7 → V8 の変更点（5 行のみ）

| 部位（実行順・形状） | V7 | V8 | 修正内容 |
|---|---|---|---|
| **C1** (`X39..55`, `Z18.25`) | `Y66.0` | **`Y65.0`** | 外側へ `−1.0 mm` |
| **C2** (`X80..96`, `Z18.25`) | `Y64.0` | **`Y63.0`** | 外側へ `−1.0 mm` |
| **C3** (`X122..138`, `Z18.25`) | `Y67.4` | **`Y66.4`** | 外側へ `−1.0 mm` |
| **1 番目 Raised（トレイ側・1 本ネジ・`X250..295`）** | `Y104.0` | **`Y97.0`** | 外側へ `−7.0 mm`（V6 位置へ戻し） |
| **2 番目 Raised（反対側・2 本ネジ・`X30..95`）** | `Y78.0` | **`Y85.0`** | 内側へ `+7.0 mm` |

Dip・Wipe・C4/C5・Inner・原点復帰は V7 と 100% 同一です。

## ファイル一覧

- 実機用: [`testPaint_finalReviced_v8_machine.gcode`](./testPaint_finalReviced_v8_machine.gcode)
- シミュレーション用: [`testPaint_finalReviced_v8_simulation.gcode`](./testPaint_finalReviced_v8_simulation.gcode)
- 生成 HTML: [`../simulator/output/testPaint_finalReviced_v8_simulation.html`](../simulator/output/testPaint_finalReviced_v8_simulation.html)
