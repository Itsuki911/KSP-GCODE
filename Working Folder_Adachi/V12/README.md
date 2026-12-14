# Full-Cycle Candidate — V12（V11 ベース・Wipe −2 mm & Raised ±1 mm）

[`../V11/`](../V11/README.md) をベースに、Wipe 高さ・Raised 1・Raised 2 を微調整した **V12** です。

## V11 → V12 の変更点

| 部位 | V11 | V12 | 修正内容 |
|---|---|---|---|
| **Part 2: Flat Wipe ×3** (`X268 → X249`, `Y10.9`) | `Z8.80` | **`Z6.80`** | 下（Z マイナス方向）へ `−2.0 mm`（水平ワイプ維持） |
| **1 番目 Raised（トレイ側・1 本ネジ・`X250..295`）** | `Y91.0` | **`Y90.0`** | 外側へ `−1.0 mm` |
| **2 番目 Raised（反対側・2 本ネジ・`X30..95`）** | `Y85.0` | **`Y86.0`** | 内側へ `+1.0 mm` |

他の全工程（Dip・C1〜C5・Inner `Y122.5 Z19.25`・原点復帰）は V11 と 100% 同一です。

## ファイル一覧

- 実機用: [`testPaint_finalReviced_v12_machine.gcode`](./testPaint_finalReviced_v12_machine.gcode)
- シミュレーション用: [`testPaint_finalReviced_v12_simulation.gcode`](./testPaint_finalReviced_v12_simulation.gcode)
- 生成 HTML: [`../simulator/output/testPaint_finalReviced_v12_simulation.html`](../simulator/output/testPaint_finalReviced_v12_simulation.html)
