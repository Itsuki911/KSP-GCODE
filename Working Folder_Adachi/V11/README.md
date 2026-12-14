# Full-Cycle Candidate — V11（V10 ベース・Inner さらに −1 mm 外側）

[`../V10/`](../V10/README.md) をベースに、Inner の Y 座標のみをさらに外側へ −1.0 mm 寄せた **V11** です。

## V10 → V11 の変更点（1 行のみ）

| 部位 | V10 | V11 | 修正内容 |
|---|---|---|---|
| **Inner** (`X0 → X360 → X0`, `Z19.25`) | `Y123.5` | **`Y122.5`** | さらに外側へ `−1.0 mm` |

他の全工程（Dip・Wipe・C1〜C5・Raised 1/2・原点復帰）は V10 と 100% 同一です。

## ファイル一覧

- 実機用: [`testPaint_finalReviced_v11_machine.gcode`](./testPaint_finalReviced_v11_machine.gcode)
- シミュレーション用: [`testPaint_finalReviced_v11_simulation.gcode`](./testPaint_finalReviced_v11_simulation.gcode)
- 生成 HTML: [`../simulator/output/testPaint_finalReviced_v11_simulation.html`](../simulator/output/testPaint_finalReviced_v11_simulation.html)
