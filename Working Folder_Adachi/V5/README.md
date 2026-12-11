# Full-Cycle Candidate — V5（全 Unit Test 合格版統合）

すべての個別 Unit Test（パレット Dip・フラット Wipe・C1〜C5・Raised 1/2・Inner・原点復帰）の最新合格版を統合したフルサイクル版 **V5** です。

## 統合元 Unit Test 一覧

| 工程 | 統合元 Unit Test | 主な座標 |
|---|---|---|
| **Part 1: Dip** | [`paltte_UnitTest/BeforeRevice/V3`](../paltte_UnitTest/BeforeRevice/V3/01_palette_dip_unit_test_before_revice_v3_machine.gcode) | `X283.0 Y5.9`, `Z-4.5`（2 秒保持）→ `Z35.0` |
| **Part 2: Flat Wipe ×3** | [`paltte_UnitTest/V3`](../paltte_UnitTest/V3/02_palette_ramp_wipe_unit_test_v3_machine.gcode) | `X268.0 → X249.0`, `Y5.9`, 傾斜なし **`Z9.80`** 一定 × 3 回 |
| **Part 3: C1〜C5** | [`Workpiece-Unit-Test/C1-5/V2`](../Workpiece-Unit-Test/C1-5/V2/01_workpiece_c1_c5_unit_test_v2_machine.gcode) | C1/C2 `Y58.0`・C3 `Y61.4`・C4/C5 `Y65.4`、`Z18.25` |
| **Part 4: Raised 2 & 1** | [`Workpiece-Unit-Test/raised/V2`](../Workpiece-Unit-Test/raised/V2/02_workpiece_raised_unit_test_v2_machine.gcode) | Raised 2 `Y88.0`・Raised 1 `Y82.0`、`Z29.25` |
| **Part 5: Inner** | [`Workpiece-Unit-Test/Inner/V6`](../Workpiece-Unit-Test/Inner/V6/03_workpiece_inner_unit_test_v6_machine.gcode) | `Y124.5`, **`Z19.25`**, `X0 → X360 → X0` |
| **Part 6: 原点復帰** | 全 Unit Test 検証済み手順 | `Z35.0` → `G0 Y0 F3000` → `G0 X0 F3000` → `G28 Z` |

## ファイル一覧

- 実機用: [`testPaint_finalReviced_v5_machine.gcode`](./testPaint_finalReviced_v5_machine.gcode)
- シミュレーション用: [`testPaint_finalReviced_v5_simulation.gcode`](./testPaint_finalReviced_v5_simulation.gcode)
- 生成 HTML: [`../simulator/output/testPaint_finalReviced_v5_simulation.html`](../simulator/output/testPaint_finalReviced_v5_simulation.html)
