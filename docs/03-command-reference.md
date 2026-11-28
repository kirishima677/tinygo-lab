# コマンドリファレンス

導入済み0.44.0のhelpでサブコマンドを確認した。表の構文は基本形。オプションは`tinygo help`、ターゲット既定値は`tinygo info NAME`を基準にする。

| コマンド | 基本例 | 用途・注意 |
|---|---|---|
| version | `tinygo version` | TinyGo、Go、LLVM版を記録 |
| env | `tinygo env` | GOROOT、TINYGOROOT、キャッシュ等 |
| targets | `tinygo targets` | 定義名一覧、ビルド成功の保証ではない |
| info | `tinygo info pico2` | triple、タグ、GC、scheduler |
| build | `tinygo build -target=pico2 -o build/main.elf ./examples/01-hello` | 出力拡張子とターゲットに注意 |
| run | `tinygo run ./examples/01-hello` | 実行環境が必要 |
| test | `tinygo test ./examples/02-arithmetic` | ランタイム制約あり |
| flash | `tinygo flash -target=pico2 ./devices/pico2/gpio` | 実機を書換える。自動実行しない |
| monitor | `tinygo monitor -target=pico2` | ポート・baudrateを確認 |
| ports | `tinygo ports` | 接続ポート列挙 |
| gdb / lldb | `tinygo gdb -target=pico2 ./devices/pico2/gpio` | プローブ・対象依存。書込みを伴い得る |
| list | `tinygo list ./examples/01-hello` | TinyGo環境でパッケージ列挙 |
| clean | `tinygo clean` | TinyGoキャッシュ削除。make cleanとは異なる |
| fix | `tinygo fix ./examples/01-hello` | Go fix analyzer。ソース変更を伴う |
| help | `tinygo help` | コマンドとフラグ一覧 |

実際のinfo pico2出力で`thumbv8m.main-unknown-unknown-eabi`、`gc.conservative`、`scheduler.tasks`を確認。全出力は環境レポートへ記録する。flash/gdbは読み取り専用の調査コマンドではない。

根拠の区分: この章の一般説明は仕様・公式資料に基づく。版依存のローカル確認は明記した範囲に限定し、実行結果は[初期検証](../reports/initial-setup.md)を参照する。

[資料索引](README.md) / [参考資料](references.md) / [用語集](glossary.md)
