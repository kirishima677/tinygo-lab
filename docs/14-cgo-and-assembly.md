# CGoとアセンブリ

FFI（Foreign function interface）は異なる言語の境界。GoからCへはimport Cとプリアンブルを用い、Cの固定幅型を明示変換する。ポインタの寿命、所有権、構造体の配置はABIに従う。CからGoを呼ぶexport方法は標準GoとTinyGoで差があるため、同じ規約として扱わない。
```bash
go run ./examples/12-cgo
go run ./examples/13-inline-assembly
```
サンプルはC経由のNOPとcompiler barrier。GNU形式の`__asm__ volatile`は削除されにくいアクセスを表すが、CPUのメモリ順序バリアと同義ではない。memory clobberはコンパイラの移動を制約する。特殊レジスタや割込み制御はCPUと特権レベルに依存する。
TinyGo独自のdevice/arm等のAsm APIもあるが、内部インターフェースを安定APIと決めつけない。導入版の実装と公式Inline assemblyを確認してから使う。外部.sを使う場合はビルドタグとABI、名前、スタック整列を合わせる。今回は外部アセンブリ呼出しは未実装。

根拠の区分: この章の一般説明は仕様・公式資料に基づく。版依存のローカル確認は明記した範囲に限定し、実行結果は[初期検証](../reports/initial-setup.md)を参照する。

[資料索引](README.md) / [参考資料](references.md) / [用語集](glossary.md)

## 今回のmacOSでのSDK問題

既定MacOSX27.0.sdkでAppleリンカが`arm64e.x1-macos`を解釈できず、標準GoのCGoとClang実行ファイルのリンクが失敗した。コンパイルとIR出力は成功するため、コード生成とシステムライブラリのリンクを分けて判断する。
既存のMacOSX26.5.sdkをプロセスに限定して指定すると両者の実行が成功した。以下のパスは今回の環境の実測例であり、スクリプトやMakefileへ固定しない。

```bash
SDKROOT=/Library/Developer/CommandLineTools/SDKs/MacOSX26.5.sdk go run ./examples/12-cgo
clang -isysroot /Library/Developer/CommandLineTools/SDKs/MacOSX26.5.sdk -O2 benchmarks/c-vs-tinygo/arithmetic.c -o build/c-arithmetic
```

システム全体のSDK設定は変更していない。他環境では利用可能なSDKとリンカの対応を確認する。
