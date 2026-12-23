# Angle_music_game

Arduino（Grove 角度センサ）と Processing を連携させたリズムゲームです。シリアル通信で受信した角度データでバーを操作し、譜面（`notes.csv`）に沿って流れてくるノーツをキャッチしよう！

## 概要

- **入力**: Arduino からシリアル通信経由で送信される角度センサ値
- **描画・音声**: Processingによる画面遷移、ノーツ描画、MP3 再生
- **譜面管理**: `data/notes.csv` の読み込みと判定処理

## ディレクトリ構成

```text
Angle_music_game/
├── Dysplay_Grove_Angle.pde          # エントリポイント（setup / draw / 画面遷移 / 音楽再生）
├── Bar.pde                          # バーの移動・描画
├── Note.pde                         # ノーツ1個分のデータ保持・描画
├── NoteManager.pde                  # 譜面読み込み、全ノーツ更新、当たり判定
├── Score.pde                        # スコア、コンボ、ミス数の管理
├── SerialManager.pde                # Arduino とのシリアル接続・受信処理
└── data/
    ├── <music>.mp3                  # 再生する楽曲ファイル
    └── notes.csv                    # 譜面データ