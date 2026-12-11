# Full-Cycle Candidate — V6（V5 実機 E2E 動画フィードバック反映版）

V5 の実機 E2E 動画（2026-12-11）の観察結果をもとに、Dip・Wipe・C1〜C3・Raised 1/2 を微調整した **V6** です。

## V5 → V6 の変更点

| 工程 | V5 | V6 | 修正内容 |
|---|---|---|---|
| **Part 1: Dip** | `Y5.9`, `Z-4.5` | **`Y10.9`**, **`Z-7.5`** | 内側へ `+5.0 mm`、下（Z マイナス方向）へ `−3.0 mm` |
| **Part 2: Flat Wipe ×3** | `Y5.9`, `Z9.80` 一定 | **`Y10.9`**, **`Z8.80`** 一定 | 内側へ `+5.0 mm`、下へ `−1.0 mm`（水平ワイプ維持） |
| **C1** | `Y58.0` | **`Y66.0`** | 内側へ `+8.0 mm` |
| **C2** | `Y58.0` | **`Y64.0`** | 内側へ `+6.0 mm` |
| **C3** | `Y61.4` | **`Y67.4`** | 内側へ `+6.0 mm` |
| **C4 / C5** | `Y65.4` / `Y65.4` | `Y65.4` / `Y65.4` | 変更なし |
| **Raised 2** | `Y88.0` | **`Y97.0`** | 内側へ `+9.0 mm` |
| **Raised 1** | `Y82.0` | **`Y84.0`** | 内側へ `+2.0 mm` |
| **Inner / 原点復帰** | `Y124.5`, `Z19.25` | `Y124.5`, `Z19.25` | 変更なし |

## ファイル一覧

- 実機用: [`testPaint_finalReviced_v6_machine.gcode`](./testPaint_finalReviced_v6_machine.gcode)
- シミュレーション用: [`testPaint_finalReviced_v6_simulation.gcode`](./testPaint_finalReviced_v6_simulation.gcode)
- 生成 HTML: [`../simulator/output/testPaint_finalReviced_v6_simulation.html`](../simulator/output/testPaint_finalReviced_v6_simulation.html)
