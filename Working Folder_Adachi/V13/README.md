# Full-Cycle Candidate — V13（V12 ベース・C1〜C3 外側 3 mm & 各部縦軸下げ調整）

[`../V12/`](../V12/README.md) をベースに、C1〜C3 の水平位置と C1〜C3 / Raised 1・2 / Inner の縦軸（Klipper Z）を下げた **V13** です。

## V12 → V13 の変更点

| 部位 | V12 | V13 | 修正内容 |
|---|---|---|---|
| **C1** (`X39..55`) | `Y64.0`, `Z18.25` | **`Y61.0`**, **`Z17.25`** | 外側へ `−3.0 mm`、下へ `−1.0 mm` |
| **C2** (`X80..96`) | `Y62.0`, `Z18.25` | **`Y59.0`**, **`Z17.25`** | 外側へ `−3.0 mm`、下へ `−1.0 mm` |
| **C3** (`X122..138`) | `Y65.4`, `Z18.25` | **`Y62.4`**, **`Z17.25`** | 外側へ `−3.0 mm`、下へ `−1.0 mm` |
| **C4 / C5** | `Y65.4`, `Z18.25` | 変更なし | — |
| **1 番目 Raised** (`X250..295`, `Y90.0`) | `Z29.25` | **`Z27.25`** | 下へ `−2.0 mm` |
| **2 番目 Raised** (`X30..95`, `Y86.0`) | `Z29.25` | **`Z27.25`** | 下へ `−2.0 mm` |
| **Inner** (`X0 → X360 → X0`, `Y122.5`) | `Z19.25` | **`Z18.25`** | 下へ `−1.0 mm` |

Dip・Wipe・C4/C5・原点復帰は V12 と 100% 同一です。

## ファイル一覧

- 実機用: [`testPaint_finalReviced_v13_machine.gcode`](./testPaint_finalReviced_v13_machine.gcode)
- シミュレーション用: [`testPaint_finalReviced_v13_simulation.gcode`](./testPaint_finalReviced_v13_simulation.gcode)
- 生成 HTML: [`../simulator/output/testPaint_finalReviced_v13_simulation.html`](../simulator/output/testPaint_finalReviced_v13_simulation.html)
