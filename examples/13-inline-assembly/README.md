# インラインアセンブリ

目的はインラインアセンブリに伴うコード生成とランタイムの費用を観察すること。使用する言語機能と入力は[main.go](main.go)を参照。

```bash
go run ./examples/13-inline-assembly
make all PKG=./examples/13-inline-assembly
make ir PKG=./examples/13-inline-assembly TARGET=pico2
make disasm PKG=./examples/13-inline-assembly TARGET=pico2
```

理論上は最適化で不要な演算・境界検査・呼出しが除去される可能性がある。グローバル入力やnoinlineも定数伝播を完全には防がない。シンボルとIRで残存を確認し、必要なら実機の入力を使う。
実測状態は[初期検証](../../reports/initial-setup.md)を参照。ビルド確認から実機動作を推論しない。
CGoとCコンパイラが必要。CPU固有NOPはビルドタグで制限している。WASM/AVRは対象外。



関連: [言語機能](../../docs/10-language-features.md)、[メモリ](../../docs/09-memory-management.md)、[解析](../../docs/07-assembly-analysis.md)。

TinyGo 0.44.0のホストでstatic inline版のC wrapperが未解決シンボルとなったため、宣言と実装を分離し、instructions.cに外部C関数を置いた。noinlineを付けて呼出し境界を観察する。関数内の命令はインラインアセンブリだが、Go→C境界は関数呼出しを含む。
