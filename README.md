# TinyGo Lab

TinyGo、Go、LLVM、アセンブリ、CPU、組込みとコンパイラ最適化を学ぶ技術実験環境。製品開発から独立して再現可能な比較を蓄積する。基本資料は日本語Markdown。

AArch64、Cortex-M0+/M33、RISC-V RV32、Xtensa、AVR、WASMを対象にする。MC68000系は比較学習用。ターゲット存在・ビルド成功・実機動作は区別する。

必要ツールはGo、TinyGo、Make、Bash 3.2以降。解析にはLLVM、WASMにはWABT、XtensaにはEspressifツールを必要に応じて使用する。自動インストールはしない。

## クイックスタート

```bash
make help
make doctor
make build
make run
make ir bitcode
make asm disasm symbols size sections headers metrics
make test
make all TARGET=pico2 OPT=2 PKG=./examples/02-arithmetic
make compare-opt TARGET=pico2
```

既定PKGは整数演算、TARGET空はホスト。OUTはbuild以下にパッケージ、ターゲット、最適化、GC、scheduler、panic別に分離する。デフォルトのホスト実行ファイルはMach-O、指定ボードは解析用ELF、WASM系は.wasm。UF2等への変換・書込みとは区別する。
llcによる.sは外部LLVMの再処理であり、リンク後の実コードはdisasmで確認する。外部LLVMと内蔵LLVMの版差は[環境記録](reports/environment/initial-environment.md)を参照。

## 構成と学び方

- [docs](docs/README.md): 技術資料22章、用語集、一次資料。
- [examples](examples/README.md): 13種類の言語サンプル。
- [experiments](experiments/README.md): 5種類の実装と追加実験計画。
- [devices](devices/README.md): ボード調査、Pico 2 GPIO/UART最小コード。
- [targets](targets/README.md): ターゲット定義方針。
- [benchmarks](benchmarks/README.md): 比較計画とC演算コード。
- [scripts](scripts/README.md): 調査、ビルド、解析、集計。
- [reports](reports/README.md): [初期検証](reports/initial-setup.md)と実験結果。
- [templates](templates/experiment.md): 実験・ベンチマーク・実機記録。
- build: Git管理しない生成物。

結果はテンプレートを複製してreportsへ整理する。公式仕様・公式説明・ソース確認・実測・理論・仮説を明示し、測っていない値を保存しない。

## 制約

初期ビルドはホストとクロスコンパイルまで。実機・無線・LCD・Cardputer-Adv固有機能は未検証。全パッケージのgo test ./...を前提にせずmake testを使う。CGo・CPU固有例は個別検証する。
不足ツールと失敗は[初期報告](reports/initial-setup.md)に記載。allは実機書込みを行わない。flashは明示的なCONFIRM_FLASH=yesを必要とする。

参照: [TinyGo公式](https://tinygo.org/docs/)、[LLVM公式](https://llvm.org/docs/)、[資料一覧](docs/references.md)。

## LLVM追加診断

`make roundtrip TARGET=pico2`でbitcode往復変換、`make verify-debug TARGET=pico2`でDWARFを検査できる。解析用LLVMは導入済みの同じメジャー版を優先し、LLVM_BINで明示固定できる。詳細は[LLVM選択](docs/02-development-environment.md#llvm選択と追加診断)と[版比較レポート](reports/compiler/llvm-compatibility.md)を参照。
