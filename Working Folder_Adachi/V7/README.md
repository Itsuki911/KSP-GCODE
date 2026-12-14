# Full-Cycle Candidate — V7（V6 ベース・Raised 1/2 微調整版）

[`../V6/`](../V6/README.md) をベースに、Raised 1・Raised 2 の Y 座標のみを調整した **V7** です。他の工程（Dip・Wipe・C1〜C5・Inner・原点復帰）は一切変更していません。

## V6 → V7 の変更点（2 箇所のみ）

| 部位 | V6 | V7 | 修正内容 |
|---|---|---|---|
| **Raised 2** (`X250..295`, `Z29.25`) | `Y97.0` | **`Y104.0`** | 内側へ `+7.0 mm` |
| **Raised 1** (`X30..95`, `Z29.25`) | `Y84.0` | **`Y78.0`** | 外側へ `−6.0 mm` |

## ファイル一覧

- 実機用: [`testPaint_finalReviced_v7_machine.gcode`](./testPaint_finalReviced_v7_machine.gcode)
- シミュレーション用: [`testPaint_finalReviced_v7_simulation.gcode`](./testPaint_finalReviced_v7_simulation.gcode)
- 生成 HTML: [`../simulator/output/testPaint_finalReviced_v7_simulation.html`](../simulator/output/testPaint_finalReviced_v7_simulation.html)
