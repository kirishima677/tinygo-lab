# コンパイラ比較

比較するのは演算コアとアプリ全体を分ける。CPU、ABI、最適化、リンク方式、ライブラリ、入力を揃え、生成コード・容量・時間を別の指標として扱う。
```bash
mkdir -p build/comparison
go build -gcflags='-S' -o build/comparison/go ./examples/02-arithmetic 2> build/comparison/go.asm
go build -gcflags='-N -l -S' -o build/comparison/go-O0 ./examples/02-arithmetic 2> build/comparison/go-O0.asm
go build -gcflags='-m=2' -o build/comparison/escape ./examples/07-pointers
go tool objdump -s 'main.multiply' build/comparison/go
GOSSAFUNC=multiply go build -o build/comparison/ssa ./examples/02-arithmetic
clang -O2 -S benchmarks/c-vs-tinygo/arithmetic.c -o build/comparison/c.s
clang -O2 -S -emit-llvm benchmarks/c-vs-tinygo/arithmetic.c -o build/comparison/c.ll
```
GOSSAFUNCはssa.htmlを現在ディレクトリへ出すことがある。成果物はbuildへ整理する。CとGoで符号付きオーバーフロー規則が異なるため固定幅unsignedを優先する。
ARM用の純粋な関数をClangで調べる場合は`--target=arm-none-eabi -mcpu=cortex-m33 -mthumb`を指定するが、これは起動コード込みの実行可能ファームウェアを作る指定ではない。bounds check、インライン化、定数畳み込み、DCE、ループ、構造体渡しとランタイム量を順に比較する。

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
