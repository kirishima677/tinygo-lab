# デバッグ情報

DWARFはソース行・型・変数・位置・インライン呼出しなどを記録する。シンボル表は名前とアドレスを持つが、それだけでソース変数を復元できない。行番号情報、unwind情報も役割が異なる。
```bash
llvm-dwarfdump --verify build/main.elf
llvm-addr2line -e build/main.elf ADDRESS
llvm-objdump -d -S -l build/main.elf
```
パスとADDRESSは実出力に合わせる。行情報があってもコンパイル時ソースが見つからないと-Sの表示は欠ける。インライン関数、消えた変数、ループ移動によりソースと命令は一対一ではない。
-no-debugとstripは観察できる情報を減らす。配布用と解析用を分け、アドレス対応に必要な元バイナリと同じビルドの情報を残す。GDB/LLDBのbacktraceが失敗した場合はunwind情報、最適化、破損したSP、スタック上限を切り分ける。

根拠の区分: この章の一般説明は仕様・公式資料に基づく。版依存のローカル確認は明記した範囲に限定し、実行結果は[初期検証](../reports/initial-setup.md)を参照する。

[資料索引](README.md) / [参考資料](references.md) / [用語集](glossary.md)

## 今回確認した制約

Pico 2のリンク済みELFに対する外部LLVM 23のllvm-dwarfdump --verifyは、DIE範囲の包含と重複エラーで失敗した。ELFのビルドとソース付き逆アセンブルの成功とは別の検証項目である。デバッグ情報の完全性をPASSとはしない。原因が生成側・リンク時DCE・検査版差のどれかは未確定。

## DWARF検査の追試

`make verify-debug TARGET=pico2`は検査ログをdwarf-verify.log、選択版をdwarf-tools.txtへ保存する。LLVM 22/23の双方、TinyGoのO0/O2双方で範囲エラーを再現した。Clang単体オブジェクトは両版で検査成功。[比較レポート](../reports/compiler/llvm-compatibility.md)に記録している。版を合わせるだけでは解消せず、生成・リンク処理の切分けが残る。
