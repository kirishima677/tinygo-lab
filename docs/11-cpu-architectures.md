# CPUアーキテクチャ

命令セット（ISA）は利用可能な命令、ABIはソフトウェア同士の約束、マイクロアーキテクチャはパイプライン等の実装。RISC/CISCの分類だけで性能は決まらない。

| 対象 | 特徴・比較軸 |
|---|---|
| AArch64 | 64bitロード・ストア、32bit固定長命令、SIMD/FPU |
| Cortex-M0+ | Thumbの小型コア、FPUなし |
| Cortex-M33 | Thumb/Thumb-2、FPU等は構成依存 |
| RISC-V RV32 | 32bit整数、M/F/C等の拡張を区別 |
| Xtensa LX7 | 構成可能なISA、ABIと機種用ツールに注意 |
| AVR | 小型8bit、Harvard型のコード/データ空間差 |
| WebAssembly | 仮想スタックマシン、ホストABIが必要 |
| Motorola 68000系 | 可変長CISC、比較学習用 |

レジスタ数、命令長、即値範囲、アドレッシング、エンディアン、非整列アクセス、乗除算、FPUを一項目ずつ比較する。Harvardでは命令とデータの空間を区別する。パイプラインと分岐予測、キャッシュは実際のコア次第。
Pico 2のRP2350にはARMとHazard3 RISC-Vがあるが、導入済みpico2定義はARM。LLVMのM68kバックエンドの存在はTinyGoのMC68010ランタイム・リンカ・ボード対応を意味しない。

根拠の区分: この章の一般説明は仕様・公式資料に基づく。版依存のローカル確認は明記した範囲に限定し、実行結果は[初期検証](../reports/initial-setup.md)を参照する。

[資料索引](README.md) / [参考資料](references.md) / [用語集](glossary.md)
