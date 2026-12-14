# Full-Cycle Candidate — V10（V9 ベース・1 番目 Raised −1 mm & Inner −1 mm）

[`../V9/`](../V9/README.md) をベースに、合格確認済みの C1〜C3・2 番目 Raised などを維持しつつ、1 番目 Raised（トレイ側・1 本ネジ・`X250..295`）と Inner をそれぞれ外側へ −1.0 mm 微調整した **V10** です。

## V9 → V10 の変更点（2 行のみ）

| 部位 | V9 | V10 | 修正内容 |
|---|---|---|---|
| **C1〜C3** | `Y64.0 / Y62.0 / Y65.4` | 変更なし | **V9 で成功確認済み** |
| **1 番目 Raised（トレイ側・1 本ネジ・`X250..295`）** | `Y92.0` | **`Y91.0`** | 外側へ `−1.0 mm` |
| **2 番目 Raised（反対側・2 本ネジ・`X30..95`）** | `Y85.0` | 変更なし | **V8 で成功確認済み** |
| **Inner** (`X0 → X360 → X0`, `Z19.25`) | `Y124.5` | **`Y123.5`** | 外側へ `−1.0 mm`（全周 1 mm 外側） |

Dip・Wipe・C4/C5・原点復帰は V9 と 100% 同一です。

## ファイル一覧

- 実機用: [`testPaint_finalReviced_v10_machine.gcode`](./testPaint_finalReviced_v10_machine.gcode)
- シミュレーション用: [`testPaint_finalReviced_v10_simulation.gcode`](./testPaint_finalReviced_v10_simulation.gcode)
- 生成 HTML: [`../simulator/output/testPaint_finalReviced_v10_simulation.html`](../simulator/output/testPaint_finalReviced_v10_simulation.html)
