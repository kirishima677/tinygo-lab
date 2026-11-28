# CとTinyGoの比較

arithmetic.cとexamples/02-arithmeticのmultiplyはuint32の8倍。初期比較はこの関数と出力296に限定する。起動処理・printfとprintlnの費用は同じではない。

```bash
mkdir -p build/c
clang -O2 benchmarks/c-vs-tinygo/arithmetic.c -o build/c/arithmetic
clang -O2 -S -emit-llvm benchmarks/c-vs-tinygo/arithmetic.c -o build/c/arithmetic.ll
```

コマンドはリポジトリルートから実行する。
配列総和、コピー、ビット操作、CRC、UTF-8比較は下記の追加コードで実装。同じ入出力とオーバーフロー規則を使い、CPU、ABI、最適化、ランタイム差を記録する。

## 共通アルゴリズムの出力比較

[Go版](go/main.go)と[追加C版](workloads.c)にはuint32総和、xorshiftビット演算、コピー、IEEE CRC32、UTF-8デコードを実装した。無効なUTF-8は1バイト消費として数える。まず同じ出力かを確認する。入力が固定のため、これは正当性のスモークテストであり速度測定ではない。

```bash
mkdir -p build/comparison
clang -O2 benchmarks/c-vs-tinygo/workloads.c -o build/comparison/c-workloads
build/comparison/c-workloads > build/comparison/c-output.txt
go run ./benchmarks/c-vs-tinygo/go > build/comparison/go-output.txt
tinygo run ./benchmarks/c-vs-tinygo/go > build/comparison/tinygo-output.txt
diff -u build/comparison/c-output.txt build/comparison/go-output.txt
diff -u build/comparison/c-output.txt build/comparison/tinygo-output.txt
```

既定SDKでリンクに失敗する環境は[環境資料](../../docs/02-development-environment.md)を参照。大規模入力・実機タイマー・反復統計の測定は今後の課題。
