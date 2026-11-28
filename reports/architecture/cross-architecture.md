# uint32演算のARM・RISC-V生成コード比較

実験日: 2026-11-29。ホストはmacOS 26.6.2 / arm64、Go 1.27.3、TinyGo 0.44.0（内部LLVM 22.1.4）、外部LLVM 22.1.8。OPT=2、GC/scheduler/panicは指定ターゲットの既定値。個々のビルドメタデータは生成物の隣に保存。実行性能の測定や実機実行は行っていない。 OPT=2。実装は[cross-architecture](../../experiments/cross-architecture/main.go)。入力37をvolatileロードし、x*8、x/8、x%8を比較する。

```bash
make ir disasm symbols size headers TARGET=pico PKG=./experiments/cross-architecture
make ir disasm symbols size headers TARGET=pico2 PKG=./experiments/cross-architecture
make ir disasm symbols size headers TARGET=esp32c3-generic PKG=./experiments/cross-architecture
```

## ELFシンボルサイズ

| ターゲット | multiply | divide | modulo |
|---|---|---|---|
| pico | 4 | 4 | 6 |
| pico2 | 4 | 4 | 6 |
| esp32c3-generic | 4 | 4 | 4 |

単位はバイトで、戻り命令も含む。nmのELFシンボルサイズを使い、逆アセンブリの表示ブロック末尾に含まれ得るアラインメント埋めを除外した。

## 実測の逆アセンブリ

以下は今回のELFから取得した命令。説明用に作ったコードではない。アドレスは今回のビルド固有で、再ビルドに依存する。

### pico

LLVM triple: `thumbv6m-unknown-unknown-eabi`

#### main.multiply（シンボルサイズ4バイト）

```asm
10004670: 00c0         	lsls	r0, r0, #0x3
10004672: 4770         	bx	lr
```

#### main.divide（シンボルサイズ4バイト）

```asm
10004674: 08c0         	lsrs	r0, r0, #0x3
10004676: 4770         	bx	lr
```

#### main.modulo（シンボルサイズ6バイト）

```asm
10004678: 2107         	movs	r1, #0x7
1000467a: 4008         	ands	r0, r1
1000467c: 4770         	bx	lr
```
### pico2

LLVM triple: `thumbv8m.main-unknown-unknown-eabi`

#### main.multiply（シンボルサイズ4バイト）

```asm
100047a0: 00c0         	lsls	r0, r0, #0x3
100047a2: 4770         	bx	lr
```

#### main.divide（シンボルサイズ4バイト）

```asm
100047a4: 08c0         	lsrs	r0, r0, #0x3
100047a6: 4770         	bx	lr
```

#### main.modulo（シンボルサイズ6バイト）

```asm
100047a8: f000 0007    	and	r0, r0, #0x7
100047ac: 4770         	bx	lr
```
### esp32c3-generic

LLVM triple: `riscv32-unknown-none`

#### main.multiply（シンボルサイズ4バイト）

```asm
42001f54: 050e         	slli	a0, a0, 0x3
42001f56: 8082         	ret
```

#### main.divide（シンボルサイズ4バイト）

```asm
42001f58: 810d         	srli	a0, a0, 0x3
42001f5a: 8082         	ret
```

#### main.modulo（シンボルサイズ4バイト）

```asm
42001f5c: 891d         	andi	a0, a0, 0x7
42001f5e: 8082         	ret
```

## 考察

全3ターゲットで8倍と符号なし8除算はシフト、剰余は下位3bitのマスクになった。Picoのmoduloは定数7を別レジスタへ置いてANDし、Pico 2は即値ANDを使っていた。どちらも戻りを含むシンボルサイズは6バイトであり、命令数が少なければ必ずバイト数も減るという関係ではない。
RISC-V版では圧縮命令の2バイト表現が使われ、moduloは戻りを含め4バイトだった。今回の小関数サイズから、CPUの実行速度やファームウェア総量を順位付けできない。USB/UART、起動、GC、リンカ構成もターゲットごとに違う。

符号付きの負数に対する除算は丸め規則が異なるので、同じ右シフトへ単純に置換できると一般化しない。比較対象はuint32だけ。Xtensa、AVR、実機サイクル、消費電力は今回未実施。ホストMach-Oのnmサイズ0は今回のELFシンボルサイズと混ぜない。

[CPU資料](../../docs/11-cpu-architectures.md) / [学習結果一覧](../compiler/learning-findings.md)
