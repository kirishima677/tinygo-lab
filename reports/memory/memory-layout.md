# 構造体配置とポインタ幅

実験日: 2026-11-29。ホストはmacOS 26.6.2 / arm64、Go 1.27.3、TinyGo 0.44.0（内部LLVM 22.1.4）、外部LLVM 22.1.8。OPT=2、GC/scheduler/panicは指定ターゲットの既定値。個々のビルドメタデータは生成物の隣に保存。実行性能の測定や実機実行は行っていない。 実装は[メモリ配置](../../experiments/memory-layout/main.go)。

## 再現手順

```bash
go run ./experiments/memory-layout
make run PKG=./experiments/memory-layout
make ir TARGET=pico PKG=./experiments/memory-layout
make ir TARGET=pico2 PKG=./experiments/memory-layout
make ir TARGET=esp32c3-generic PKG=./experiments/memory-layout
```

## 実行とコンパイル時解析の区別

| 確認対象 | Aサイズ | A整列 | A.Value位置 | Bサイズ | B.Mode位置 | intサイズ | pointerサイズ | 根拠 |
|---|---|---|---|---|---|---|---|---|
| 標準Go darwin/arm64 | 12 | 4 | 4 | 8 | 5 | 8 | 8 | ホスト実行 |
| TinyGo darwin/arm64 | 12 | 4 | 4 | 8 | 5 | 8 | 8 | ホスト実行 |
| TinyGo pico | 12 | 4 | 4 | 8 | 5 | 4 | 4 | 出力用IR定数 |
| TinyGo pico2 | 12 | 4 | 4 | 8 | 5 | 4 | 4 | 出力用IR定数 |
| TinyGo esp32c3-generic | 12 | 4 | 4 | 8 | 5 | 4 | 4 | 出力用IR定数 |

単位はバイト。クロスターゲットの3行は実機実測ではなく、unsafeの演算がコンパイル時に解決され、出力関数へ渡された定数を読み取った結果。

標準Go実出力:

```text
12 4 4 8 5 8 8
37 37
```

TinyGoホスト実出力:

```text
0x000000000000000c 0x0000000000000004 0x0000000000000004 0x0000000000000008 0x0000000000000005 0x0000000000000008 0x0000000000000008
37 37
```

TinyGoではunsafe.Sizeof等のuintptr値が16進のポインタ形式で表示される。このサンプルでは、表示文字列ではなく数値に直して比較する。

## クロス出力の根拠

以下は実際のIRから出力関数呼出しを抽出したもの。runtime.printptrは今回の実装上の関数名であり、安定した計測APIとして使うものではない。

### pico

```llvm
  tail call fastcc void @runtime.printptr(i32 12), !dbg !14979
  tail call fastcc void @runtime.printptr(i32 4), !dbg !14979
  tail call fastcc void @runtime.printptr(i32 4), !dbg !14979
  tail call fastcc void @runtime.printptr(i32 8), !dbg !14979
  tail call fastcc void @runtime.printptr(i32 5), !dbg !14979
  tail call fastcc void @runtime.printptr(i32 4), !dbg !14979
  tail call fastcc void @runtime.printptr(i32 4), !dbg !14979
```
### pico2

```llvm
  tail call fastcc void @runtime.printptr(i32 12), !dbg !16652
  tail call fastcc void @runtime.printptr(i32 4), !dbg !16652
  tail call fastcc void @runtime.printptr(i32 4), !dbg !16652
  tail call fastcc void @runtime.printptr(i32 8), !dbg !16652
  tail call fastcc void @runtime.printptr(i32 5), !dbg !16652
  tail call fastcc void @runtime.printptr(i32 4), !dbg !16652
  tail call fastcc void @runtime.printptr(i32 4), !dbg !16652
```
### esp32c3-generic

```llvm
  tail call fastcc void @runtime.printptr(i32 12), !dbg !12226
  tail call fastcc void @runtime.printptr(i32 4), !dbg !12226
  tail call fastcc void @runtime.printptr(i32 4), !dbg !12226
  tail call fastcc void @runtime.printptr(i32 8), !dbg !12226
  tail call fastcc void @runtime.printptr(i32 5), !dbg !12226
  tail call fastcc void @runtime.printptr(i32 4), !dbg !12226
  tail call fastcc void @runtime.printptr(i32 4), !dbg !12226
```

## 配置の読み方

Aはuint8→uint32→uint8で、Value前と末尾に隙間が必要。Bはuint32を先に置くことで隙間が減り、今回は12から8バイトになった。CPUのポインタ幅が8から4へ変わっても、これらのフィールドは固定幅整数なので構造体サイズは同じだった。

値渡しとポインタ渡しの出力はいずれも37だったが、呼出しやコピーが最適化で消え得るため、ここから費用差は測れない。メモリ節約率は単一構造体だけでなく配列個数、整列、別オブジェクトの管理費用まで含めて考える。

[メモリ資料](../../docs/09-memory-management.md) / [学習結果一覧](../compiler/learning-findings.md)
