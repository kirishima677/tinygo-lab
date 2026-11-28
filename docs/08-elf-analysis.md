# ELF解析

ELFヘッダはクラス（ELF32/64）、エンディアン、マシン、エントリーポイント、各ヘッダ位置を持つ。セクションはリンク・解析の単位、セグメントはロード時の単位であり、対応は一対一ではない。

| セクション | 内容・メモリとの関係 |
|---|---|
| .text / .rodata | 命令 / 読取り専用データ。通常Flash |
| .data | 初期値ありの書込みデータ。Flashに初期値、実行時RAM |
| .bss | ゼロ初期化データ。通常ファイルに実体バイトを持たずRAMを消費 |
| .init / .fini | 初期化・終了処理。ターゲットによって存在しない |
| .symtab / .strtab | シンボルと名前 |
| .debug_info / .debug_line | 型・変数と行番号のDWARF |

```bash
llvm-readelf -h -S -l -s -r build/main.elf
llvm-readelf -a build/main.elf
llvm-size -A build/main.elf
llvm-nm --print-size --size-sort build/main.elf
```
入力はmake出力の実パスへ置換する。VMA（Virtual memory address）は実行時配置、LMA（Load memory address）は初期値の格納場所。SRAM上の.dataとFlash上の初期イメージは同じ容量を二重計上する目的が異なる。
静的リンクは依存を結合し、動的リンクは実行時のシンボル解決も利用する。ベアメタルでは通常OSの動的ローダーを前提にしない。再配置表は未確定参照を示すが、リンク済みELFで消えていても異常ではない。
ファイル容量にはデバッグとヘッダが含まれ、RAMのstack/heapは別途必要。Flash/RAMの確定にはリンカスクリプトとmap、起動実装も見る。macOSホストはMach-Oなのでreadelfを使わずllvm-objdump --machoを使う。WASMはwasm-objdumpを使う。

根拠の区分: この章の一般説明は仕様・公式資料に基づく。版依存のローカル確認は明記した範囲に限定し、実行結果は[初期検証](../reports/initial-setup.md)を参照する。

[資料索引](README.md) / [参考資料](references.md) / [用語集](glossary.md)

## 自分で比較する順序

まずreadelf -hでMachineがARMかRISC-Vか、ClassとEndianが期待通りかを確認する。次に-lでLOAD領域、-Sでセクションとアドレスを読む。.bssがNOBITSなら、ファイルに初期ゼロを並べず起動時にゼロ化する方式だと読み取れる。
.textだけでFlash総量を見積もらず、.rodata相当の統合先と.dataのLMAも調べる。RAMは.data+.bssのほか、予約stack、heap、アラインメントとランタイム領域を含む。別々の領域を総和する前にmapで重複や包含関係を確かめる。
最後にnmのサイズと逆アセンブリを照合する。関数サイズが減っていても呼出し先の共通ランタイムへ処理を移した可能性があるため、関数単独と全体の容量を併記する。
