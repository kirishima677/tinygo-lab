# 並行処理

目的は並行処理に伴うコード生成とランタイムの費用を観察すること。使用する言語機能と入力は[main.go](main.go)を参照。

```bash
go run ./examples/11-goroutines
make all PKG=./examples/11-goroutines
make ir PKG=./examples/11-goroutines TARGET=pico2
make disasm PKG=./examples/11-goroutines TARGET=pico2
```

理論上は最適化で不要な演算・境界検査・呼出しが除去される可能性がある。グローバル入力やnoinlineも定数伝播を完全には防がない。シンボルとIRで残存を確認し、必要なら実機の入力を使う。
実測状態は[初期検証](../../reports/initial-setup.md)を参照。ビルド確認から実機動作を推論しない。
標準Goのホスト実行が基本。TinyGoでの実行可否はターゲットとランタイムに依存する。
scheduler=noneではgoroutine/channel実行を想定しない。


関連: [言語機能](../../docs/10-language-features.md)、[メモリ](../../docs/09-memory-management.md)、[解析](../../docs/07-assembly-analysis.md)。
