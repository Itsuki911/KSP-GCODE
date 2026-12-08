# KSP-GCODE Local OSS Simulator (`Working Folder_Adachi/simulator`)

ローカル環境で **KSP 回転塗布機（X=ターンテーブル回転角 deg, Y=半径リニア mm, Z=ノズル昇降 mm, ボールバルブサーボ）** の動作を検証するための OSS シミュレータ環境です。

## 構成ファイル

- `klipper_sim.py` — リポジトリ内の Klipper 実コード（`GCodeMove`, `Move`, `LookAheadQueue`）と `printer_data/config/printer.cfg` の設定をそのまま読み込み、台形速度計画・ホーミング・待機・円筒/極座標変換・実表面周速を計算。
- `workpiece_model.py` — `Worker-Image.jpeg` を参考に座標・高さ整合を取って新規設計したパラメトリック 3D ワークモデル（鋳物本体、中央加工リング、外周5ボルトボス C1〜C5、段差パッド Raised 1/2、青色パージパッド）。軌道の視認性を損なわない半透明＋輪郭線設計。
- `ksp_machine.xml` — MuJoCo 3D 機構モデル（ターンテーブル回転軸 X + 半径スライド Y + 昇降ヘッド Z + ボールバルブサーボレバー）。
- `mujoco_sim.py` — MuJoCo によるヘッドレス衝突・最小クリアランス（床面＋ワーク各部位との `mj_geomDistance`）・逆動力学トルク/推力計算、および 3D ワーク＋軌道線を同時描画するリアルタイム 3D GUI ビューワ。
- `visualize.py` — 単一 HTML 完結型（ダウンロードして開くだけで動作）の Three.js 3D マルチビューアニメーション HTML（**実機モード：ワーク回転＋ノズル Y/Z 移動** ⇔ **ワーク固定モード** 切替、斜め/真上/真横/正面/ノズル近接カメラ、3D+真上+真横の同時多視点表示、同期2Dテレメトリ、下部コントロール＆凡例の分離配置）、Matplotlib PNG サマリ、一覧ダッシュボード `output/index.html` を生成。
- `run_sim.py` — 統合 CLI エントリポイント（`--no-workpiece` でワーク非表示も可）。

## 使い方

### 1. 全単一モーションテスト (`single_motion_tests/*.gcode`) + `testPaint*.gcode` を一括シミュレーション
```bash
cd /Users/adachiitsuki/KSP-GCODE
python3 "Working Folder_Adachi/simulator/run_sim.py" --all
open "Working Folder_Adachi/simulator/output/index.html"
```

### 2. 任意の1ファイルを MuJoCo 3D ビューワでリアルタイム再生（macOS は `mjpython` を使用）
```bash
cd /Users/adachiitsuki/KSP-GCODE
mjpython "Working Folder_Adachi/simulator/run_sim.py" \
  "Working Folder_Adachi/single_motion_tests/13_clearance_check_high_z.gcode" \
  --view --speed 2.0
```
`testPaint.gcode` の全工程を見る場合：
```bash
mjpython "Working Folder_Adachi/simulator/run_sim.py" \
  "Working Folder_Adachi/testPaint.gcode" \
  --view --speed 2.0 --loop
```

### 3. ワーク / 治具の STL メッシュを載せて衝突・クリアランス判定する場合
```bash
python3 "Working Folder_Adachi/simulator/run_sim.py" \
  "Working Folder_Adachi/single_motion_tests/13_clearance_check_high_z.gcode" \
  --workpiece-stl /path/to/workpiece.stl --workpiece-scale 0.001
```

### 4. バルブ応答遅れ（例: 250 ms）や回転中心オフセットを仮定して検証する場合
```bash
python3 "Working Folder_Adachi/simulator/run_sim.py" \
  "Working Folder_Adachi/testPaint.gcode" \
  --valve-response-ms 250 --r-center 180.0
```

## 注意事項（実機検証との切り分け）
- 本シミュレータは Klipper の軌道計画・円筒/極座標運動学・3D幾何干渉を検証するものであり、TMC2209 電気異常（`s2vsa`）、StealthChop 実負荷脱調、リミットスイッチ配線極性、実液体の流体挙動は代替しません。
- 元の `gcodes/*.gcode`、`printer_data/`、`Working Folder_Adachi/testPaint.gcode` は一切変更しません。

### エンドストップ入力確認のシミュレーション

`00_endstop_sensor_check.gcode` は `--all` に含まれます。個別実行も可能です。

```bash
python3 "Working Folder_Adachi/simulator/run_sim.py" "Working Folder_Adachi/single_motion_tests/00_endstop_sensor_check.gcode"
```

待機とメッセージ・読み取り時刻を再現しますが、実センサーの遮光、入力レベル、配線、合否はシミュレーションできません。`QUERY_ENDSTOPS` の結果は不明として警告します。実機のコンソールで確認してください。

### Inner円環上のシミュレーション候補

`testPaint_inner_ring_simulation.gcode` は `--all` に含まれ、元の `testPaint.gcode` と別のHTMLに表示されます。innerのY座標のみを `Y180` から `Y131` に変更しています。既定の回転中心 `r_center=180 mm` と、モデルの円環半径 `40..58 mm` の仮定では、半径49 mmの円環中央を通ります。形状、Y原点、ローラーの接触幅とZ高さは未実測であり、実機への使用は校正まで行わないでください。シミュレーターは実際の塗膜やローラー接触を検証しません。

```bash
python3 "Working Folder_Adachi/simulator/run_sim.py" "Working Folder_Adachi/testPaint_inner_ring_simulation.gcode" --no-mujoco
```

### 新パレットでの前処理とinner塗布

`testPaint_finalReviced_simulation.gcode` は溝で4往復した後、バルブを閉じ、仕切りをZ47.250で越えて7°の坂で2往復してから塗布に移ります。溝の中心軌道はX276.5–286.5、Y5、Z19です。坂はX268–249、Y5で、勾配方向の水平距離56.97 mmに対してZが約7.00 mm上がります。折り返しはパレットの壁と仕切りから内側に置いています。

添付図はmmとして読み取りました。全長143.2 mm、幅は位置により70.4–80.4 mm、溝側は約51 mm、リブ付きの坂は68.2 mmです。同名の `newpallet.stl` は長手方向の外接寸法が約144.9 mmです。HTMLにはSTL形状を表示し、MuJoCoでは0.75 mm格子の上面形状でノズルの干渉を検出します。STLのリブ面の勾配は約5°で、シミュレーション上は指定の7°に補正しています。

パレットの取付位置は、X268を角度基準とし、STL座標から半径方向に42 mm外側、基部をZ13と仮定しています。この配置ではパレットがターンテーブルの外周から張り出します。実機では固定方法、側壁とヘッドのクリアランス、溝の接触高さと坂の実勾配を確認してください。

innerはホルダーをY131からY111へ移動し、Z8でX0→360→0と回します。HTMLの緑の点は、ホルダーから20 mm内側にあると仮定したローラー接触位置です。MuJoCoの干渉判定はノズル形状を対象とし、ローラー本体と液面はモデル化していません。

`testPaint_finalReviced_machine.gcode` は同じ実行命令を持つ実機用候補です。重複表示を避けるため `--all` ではシミュレーション版を表示します。

### 実測寸法の反映（2026-12-08）

`workpiece_model.py` と `palette_model.py` を実測値に合わせました（以前のモデルは写真からの推定）。

| 項目 | 実測値 | モデル |
|---|---|---|
| ワーク直径 | 170 mm | 半径85 mm の円盤 |
| Inner円 | 半径50 mm、リム厚12 mm | リム r38–50 mm |
| 角の円 C1/C3/C4/C5 | 直径20 mm、左右140・上下163・対角205 mm | 半径105 mm（3寸法の最小二乗）、角度はG-codeの47/130/226.5/309° |
| 縁の小円 C2 | 直径14 mm | 88°、半径96 mm（スケッチから推定） |
| 2本ネジ長方形 Raised 1 | 長さ60 mm、高さ11 mm | 中心62°、r52.5–77.5 mm（幅25 mmは推定） |
| 1本ネジ長方形 Raised 2 | 長さ35 mm、高さ11 mm | 中心273°、r55–75 mm（幅20 mmは推定） |
| トレイ端〜ワーク中心 | 180 mm | トレイ外端を r180 に配置（半径方向シフト 42 → 0.6 mm） |
| ワーク上面〜ローラー下端 | 30 mm | Z原点（Z47.250）で測定したと仮定し、ワーク上面を Z17.25 |

トレイは実機で2 cm低いため、モデルの基部を Z13 から Z-7 に下げました。MuJoCo の高さマップはトレイ基部から作るので、Z0 より下の形状も扱えます。

`testPaint_finalReviced_*.gcode` のZ変更：

- トレイ部分（シミュレーション時刻 2.50–11.78 s）は20 mm下げました。溝は Z19 から Z0 です。Z-1 は下限（`position_min: 0`）より下になるため、Z0 で止めています。仕切り越えは Z27.250、坂は Z14.54–21.54 です。
- その後のprint部分は20 mm上げました（円 Z26、移動 Z31、Raised Z36、Inner Z28）。Z47.250（上端のエンドストップ）を超える指令は Z47.250 で止めています。

> [!WARNING]
> Y座標と回転中心 `r_center=180 mm` は変更していません。実測寸法のモデルでは次のずれが出ます。
> - Y5（r175）の溝の軌道がトレイ外壁と干渉します。溝の中心は r≈134 mm（Y≈46 相当）です。
> - Circle の Y45/47（r135/133）は、角の円（r105 ⇒ Y75 相当）や C2（r96 ⇒ Y84 相当）の上を通りません。
> - Raised の Y77（r103）は長方形（r65 ⇒ Y115 相当）の上を通りません。
> - Inner の Y111・Z28 は、長方形の上面（Z28.25）と r69 で交差します。
> - 溝の Z0 では、ノズル先端がターンテーブル上面の高さと同じになります。
