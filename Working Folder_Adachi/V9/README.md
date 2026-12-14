# Full-Cycle Candidate — V9（V8 ベース・C1〜C3 −1 mm & 1 番目 Raised −5 mm）

[`../V8/`](../V8/README.md) をベースに、合格確認済みの 2 番目 Raised（反対側・2 本ネジ・`X30..95`, `Y85.0`）などは維持しつつ、C1〜C3 と 1 番目 Raised（トレイ側・1 本ネジ・`X250..295`）を外側へ微調整した **V9** です。

## V8 → V9 の変更点（4 行のみ）

| 部位（実行順・形状） | V8 | V9 | 修正内容 |
|---|---|---|---|
| **C1** (`X39..55`) | `Y65.0` | **`Y64.0`** | 外側へ `−1.0 mm` |
| **C2** (`X80..96`) | `Y63.0` | **`Y62.0`** | 外側へ `−1.0 mm` |
| **C3** (`X122..138`) | `Y66.4` | **`Y65.4`** | 外側へ `−1.0 mm` |
| **1 番目 Raised（トレイ側・1 本ネジ・`X250..295`）** | `Y97.0` | **`Y92.0`** | 外側へ `−5.0 mm` |
| **2 番目 Raised（反対側・2 本ネジ・`X30..95`）** | `Y85.0` | `Y85.0` | **V8 で成功確認済み（変更なし）** |

Dip・Wipe・C4/C5・Inner・原点復帰は V8 と 100% 同一です。

## ファイル一覧

- 実機用: [`testPaint_finalReviced_v9_machine.gcode`](./testPaint_finalReviced_v9_machine.gcode)
- シミュレーション用: [`testPaint_finalReviced_v9_simulation.gcode`](./testPaint_finalReviced_v9_simulation.gcode)
- 生成 HTML: [`../simulator/output/testPaint_finalReviced_v9_simulation.html`](../simulator/output/testPaint_finalReviced_v9_simulation.html)
