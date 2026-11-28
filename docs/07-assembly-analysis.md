# アセンブリ解析

アセンブリ（Assembly）は機械命令を可読表記したもの。IRからllcで生成する.sはリンク前、実行ファイルの逆アセンブルはリンク後なので、再配置・緩和・デッドコード除去で異なり得る。
```bash
make asm disasm symbols TARGET=pico2
# 以下は入力パスとシンボルを実出力に合わせる
llvm-objdump -d -S -l build/main.elf
llvm-nm build/main.elf
llvm-objdump --disassemble-symbols=main.multiply build/main.elf
```
シンボル名は先にnmで確認する。存在しない場合は最適化による消失、マングリング、デバッグ除去を調べる。

| オプション | 観察対象 |
|---|---|
| -d / -D | コード領域 / 全領域の逆アセンブル |
| -S / -l | ソース / 行番号。DWARFが必要 |
| -t / -h / -s / -r | シンボル / セクションヘッダ / 内容 / 再配置 |
| --no-show-raw-insn | 命令バイト非表示 |
| --disassemble-symbols | 指定シンボル |
| --start-address / --stop-address | アドレス範囲 |

PCは実行位置、SPはスタック、リンクレジスタは戻り先を保持する。プロローグ/エピローグは保存レジスタとスタックフレームを管理するが最適化で省略され得る。即値・レジスタ・メモリアドレスのオペランドを見分け、load/store、比較と条件分岐、call/returnを追う。PC相対参照とリテラルプールは定数/アドレスの取得に現れる。
ARMではThumb命令幅と条件フラグ、RISC-Vではa0等のABI名と圧縮命令、Xtensaではwindowed/call0 ABI差を意識する。GoのPlan 9表記をGNU/LLVM構文へそのまま移植しない。
外部LLVM 23の登録ターゲットにXtensaなし。Xtensa ELFにはEspressifのxtensa-esp32s3-elf-objdumpまたはxtensa-esp-elf-objdumpが必要。スクリプトは検出できなければ失敗する。UF2/BIN/HEXはELFと違いシンボルやセクションを保持しない。

根拠の区分: この章の一般説明は仕様・公式資料に基づく。版依存のローカル確認は明記した範囲に限定し、実行結果は[初期検証](../reports/initial-setup.md)を参照する。

[資料索引](README.md) / [参考資料](references.md) / [用語集](glossary.md)

Mach-Oのllvm-nm --print-sizeはゼロを返すというツール警告を実測した。関数サイズとして解釈せず、ELFのシンボルサイズやアドレス範囲を別途検討する。
