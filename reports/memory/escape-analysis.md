# 脱出解析と実際の割当て命令

実験日: 2026-11-29。ホストはmacOS 26.6.2 / arm64、Go 1.27.3、TinyGo 0.44.0（内部LLVM 22.1.4）、外部LLVM 22.1.8。OPT=2、GC/scheduler/panicは指定ターゲットの既定値。個々のビルドメタデータは生成物の隣に保存。実行性能の測定や実機実行は行っていない。 この実験はホストターゲット。実装は[main.go](../../experiments/escape-analysis/main.go)。

## 方法

局所変数、局所ポインタ、返却ポインタ、クロージャ、interface、makeを並べ、TinyGoの診断・IRと標準Goの診断を比較する。ソース構文だけで配置を決めず、最適化後に対象が残っているかも確認する。

```bash
make allocs ir PKG=./experiments/escape-analysis
go build -gcflags="-m=2" -o build/learning/escape-go ./experiments/escape-analysis
make run PKG=./experiments/escape-analysis
```

## 観測

TinyGoの対象パッケージに対するprint-allocs実出力（絶対パスのリポジトリ部分だけ省略）:

```text
experiments/escape-analysis/main.go:25:42: object allocated on the heap: escapes at line 25
experiments/escape-analysis/main.go:19:14: object allocated on the heap: escapes at line 19
experiments/escape-analysis/main.go:16:22: object allocated on the heap: escapes at line 16
```

ホストIRのreturnedPointer、capture、allocateにそれぞれ残る割当て命令:

```llvm
  %x1 = tail call fastcc align 8 dereferenceable(8) ptr @runtime.alloc(i64 8, ptr nonnull inttoptr (i64 3 to ptr)), !dbg !4573
  %x1 = tail call fastcc align 8 dereferenceable(8) ptr @runtime.alloc(i64 8, ptr nonnull inttoptr (i64 3 to ptr)), !dbg !4579
  %makeslice.buf = tail call fastcc align 1 dereferenceable(37) ptr @runtime.alloc(i64 37, ptr nonnull inttoptr (i64 3 to ptr)), !dbg !4590
```

ホスト実行出力:

```text
38 38 37 37 37 38
```

| 対象 | 標準Go -m=2の観測 | TinyGo O2の観測 |
|---|---|---|
| returnedPointer | x moved to heap | runtime.allocに8バイト要求 |
| capture | xとfunc literalがescape | 捕捉値用に8バイト要求、返却表現も最適化 |
| allocate | make([]byte,n) escapes | この入力では37バイト要求 |
| box | x escapes to heapと診断 | box関数の定義と対応割当ては最終IRに残っていない |
| local/localPointer | 当該関数のheap移動診断なし | 独立定義は最終IRに残っていない |

## 考察

ポインタを返す関数では、呼出し後も値が必要なため寿命が延びる。クロージャは値を更新するため捕捉状態が必要になる。ただし何個のオブジェクトに分けるかは実装と最適化に依存する。
標準Goのescape診断とTinyGoの最終IRは同じ段階の情報ではない。boxについて標準Goがescapeと診断しても、TinyGoではこのプログラム全体に対する最適化で変換が消えている。interfaceは必ず割当てる、と一般化できない。

8/8/37はruntime.allocへの要求値であり、アロケータの管理領域、整列、最小割当て、GC用情報を含む実ヒープ消費量ではない。print-allocsの行数を実行時の割当て回数やGC回数に置換しない。ランタイムのtask_threads側にも診断が出たが、上の表は実験関数だけを対象にしている。

## 制約

入力37が固定され、多数の関数が特殊化・除去された。これは現在の観測として有用だが、あらゆる入力の費用を示さない。動的入力とinterfaceの実装候補を増やす追試、GC停止時間、実ヒープ高水位は未検証。

[メモリ資料](../../docs/09-memory-management.md) / [学習結果一覧](../compiler/learning-findings.md) / [保留課題](../open-issues.md)
