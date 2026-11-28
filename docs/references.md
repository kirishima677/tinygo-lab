# 参考資料

調査日: 2026-11-28。オンライン資料は更新されるためローカルhelp・版固定ソースを併用する。リンク応答確認はレポートに記録する。

- [TinyGo docs](https://tinygo.org/docs/): 機能と導入。
- [TinyGo usage](https://tinygo.org/docs/reference/usage/): コマンドとフラグ。
- [TinyGo Pipeline](https://tinygo.org/docs/concepts/compiler-internals/pipeline/): コンパイル工程。
- [TinyGo source](https://github.com/tinygo-org/tinygo): 実装。検証時はv0.44.0を指定。
- [TinyGo releases](https://github.com/tinygo-org/tinygo/releases): 版ごとの変更。
- [TinyGo drivers](https://github.com/tinygo-org/drivers): 周辺機器ドライバ。
- [LLVM](https://llvm.org/docs/): コンパイラ基盤。
- [LLVM LangRef](https://llvm.org/docs/LangRef.html): IR仕様。
- [LLVM tools](https://llvm.org/docs/CommandGuide/): 解析コマンド。
- [Clang](https://clang.llvm.org/docs/): Cコンパイラ。
- [Go docs](https://go.dev/doc/): 標準Go。
- [Go spec](https://go.dev/ref/spec): 言語規則。
- [Compiler Explorer](https://godbolt.org/): 生成コードの補助比較。
- [Arm ABI](https://github.com/ARM-software/abi-aa): AAPCS32/64。
- [RISC-V specs](https://riscv.org/specifications/): ISA仕様。
- [RISC-V ABI](https://github.com/riscv-non-isa/riscv-elf-psabi-doc): レジスタとABI。
- [Espressif](https://docs.espressif.com/projects/esp-idf/en/stable/esp32s3/): ESP32-S3とツール。
- [Raspberry Pi](https://www.raspberrypi.com/documentation/microcontrollers/): Picoとデータシート。
- [Cardputer-Adv](https://docs.m5stack.com/en/core/Cardputer-Adv): 製品仕様と回路図。
- [WASM spec](https://webassembly.github.io/spec/core/): 仮想命令仕様。
- [ELF](https://gabi.xinuos.com/): ELF ABI仕様。
- [DWARF](https://dwarfstd.org/): デバッグ情報仕様。

## リンク確認結果

22件を確認。PythonのHTTP取得で21件が200、Raspberry Piは403だったがWeb検索ツールで同じ公式ページの内容とデータシート導線を確認した。HTTPアクセス制御とページ不存在を区別する。確認は2026-11-28時点。
