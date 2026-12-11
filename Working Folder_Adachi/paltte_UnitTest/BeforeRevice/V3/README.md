# Palette Dip Unit Test — BeforeRevice V3（動画検証・原点復帰修正版）

V1・V2 の実機テスト動画（2026-12-11）を確認し、2 つの不具合原因を修正した **Dip 単体テスト V3** です。

## 動画から確認できた原因と対策

### 1. V2 で下方向（Dip）へ動かなかった原因
- V2 動画では、`00:07` 時点で **`X283.0 Y5.9` の横位置はパレット槽の中央にきれいに収まっている** ことが確認できました（V1 の内側スレスレ接触は解消）。
- その直後に Z が下がらなかった原因は、実機側の `printer.cfg` で `[stepper_z]` の `position_min` が **`0` のまま** であり、V2 の `G0 Z-4.5 F600` が Klipper に **`Move out of range`** として拒否・中断されたためです。
- **対策（実機側で必須）**：
  Mainsail の `printer.cfg` で `[stepper_z]` の `position_min: 0` を **`position_min: -40`**（または `-10`、[`Working Folder_Adachi/printer.cfg`](../../../printer.cfg) と同じ設定）に変更し、**`SAVE & RESTART`（`FIRMWARE_RESTART`）** を実行してから V3 を動かしてください。
  （※ Klipper の仕様上、G-code 側だけでは `position_min: 0` を越えて `Z-4.5` に下げることはできません。）

### 2. V1 で最後の原点復帰が機能しなかった原因
- V1 動画の `00:18–00:24` では、Z が最上部まで上がったあと X・Y が原点（`0, 0`）へ戻らずそのまま終了していました。
- V1/V2 の終了部では **`G0 Z47.250`** で Z エンドストップ位置へ直接当てた直後に **`G28 Z`** → **`G28 X Y`** を呼んでいたため、エンドストップ上で再ホーミングが止まり、X/Y の復帰へ進めていませんでした。
- **対策（V3 G-code で修正済み）**：
  1. まず `G0 Z35.0 F600` でパレット縁（`Z23`）より上へ引き上げる
  2. 安全高さ `Z35.0` のまま **`G0 Y0 F3000`** → **`G0 X0 F3000`** で明示的に X・Y を原点 `(0, 0)` へ戻す
  3. 最後に `Z35.0`（エンドストップから 12.25 mm 手前）から **`G28 Z`** で Z を確実に原点復帰する

## ファイル一覧

- 実機用: [`01_palette_dip_unit_test_before_revice_v3_machine.gcode`](./01_palette_dip_unit_test_before_revice_v3_machine.gcode)
- シミュレーション用: [`01_palette_dip_unit_test_before_revice_v3_simulation.gcode`](./01_palette_dip_unit_test_before_revice_v3_simulation.gcode)
- 生成 HTML: [`../../../simulator/output/01_palette_dip_unit_test_before_revice_v3_simulation.html`](../../../simulator/output/01_palette_dip_unit_test_before_revice_v3_simulation.html)（Klipper 警告 0 件、`T = 23.39 s`）
