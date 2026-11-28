# 初期コンパイラ解析

実験日: 2026-11-28（Asia/Tokyo）。macOS 26.6.2 arm64、Go 1.27.3、TinyGo 0.44.0（LLVM 22.1.4）、解析LLVM 23.1.6。
対象: examples/02-arithmetic、TARGET=pico2、OPT=2、GC/scheduler/panicはターゲット既定値（conservative/tasks/print）。コマンド: `make -j4 all TARGET=pico2`。

## 実測の生成命令

`llvm-nm`でmain.multiplyが存在することを確認してから、`llvm-objdump --disassemble-symbols=main.multiply`を実行した。以下は今回のELFからの実測出力抜粋。説明用に創作した命令ではない。

```asm
100047a0 <main.multiply>:
100047a0: 00c0          lsls r0, r0, #0x3
100047a2: 4770          bx lr
```

uint32の8倍が左シフトとして生成された。このアドレスは今回のビルド固有であり再ビルド後の固定値として使わない。初版では通常のグローバル定数入力が伝播して関数が消失した。volatile入力へ修正後に残存を確認した。noinlineだけでは定数伝播や関数消失を防げない。

## 解析ツールの制約

- Mach-Oのllvm-nm --print-sizeは警告を出してサイズ0を返した。関数サイズ実測とは扱わない。
- bitcodeは生成でき、LLVM 23のllvm-disでテキスト化できた。しかしllvm-asでの再構成はsummaryのllvm.returnaddress参照エラーでFAIL。LLVM 22のツールでの追試が必要。
- 元の.llに対する`opt -passes='default<O1>'`はPASS。通常のTinyGoパイプラインと等価とは主張しない。
- Pico 2 ELFのllvm-dwarfdump --verifyはDIE範囲の包含・重複エラーでFAIL。デバッグ情報の完全性は未保証。

## 最適化比較

O0/1/2/s/zについてビルド、IR、bitcode、外部llcの.s、逆アセンブリ、シンボル、セクション、容量、メタデータを収集した。速度は測っていない。結果表は[最適化比較](../benchmarks/initial-optimization.md)。

生データはbuild/validationおよびbuild/examples/02-arithmetic/pico2以下。buildはGit管理しないため、本報告には再現コマンドと重要な結果だけを残す。

[初期構築](../initial-setup.md) / [LLVM IR](../../docs/06-llvm-ir.md) / [ELF](../../docs/08-elf-analysis.md)

## 後続調査

[LLVM版比較とDWARF切り分け](llvm-compatibility.md)を追加した。導入済みLLVM 22.1.8でbitcode往復変換に成功。リンク前.oは両版のDWARF検査に成功し、リンク済みELFの失敗は両版で再現した。当初の結果は履歴として保持する。
