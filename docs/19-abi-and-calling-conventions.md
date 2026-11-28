# ABIと呼出し規約

APIはソースで使う機能、ABI（Application binary interface）はバイナリ間の約束。呼出し規約には引数・戻り値、caller-saved/callee-savedレジスタ、スタック整列、構造体の受渡し、可変長引数、間接呼出しが含まれる。
AAPCS32では一般的な整数引数はr0〜r3、AAPCS64ではx0〜x7、RISC-V整数ABIではa0〜a7を使う。ただし型・幅・FPU規約で変わるのでABI仕様を確認する。callee-savedは呼ばれた側が復元し、caller-savedは呼出し側が必要なら保存する。
大きい構造体戻り値は隠れたポインタを使うことがあり、Goの複数戻り値とCのstruct returnは同一ではない。スタックフレームとレジスタ保存を逆アセンブリで追い、CGoの境界と内部関数を区別する。
TinyGo内部関数が常にC ABIと同じとは限らない。標準Go固有ABI、Xtensaのwindowed/call0、AVRの型幅・レジスタ割付けも別に扱う。ABIの説明だけで外部.sを安全に呼べるとは判断しない。

根拠の区分: この章の一般説明は仕様・公式資料に基づく。版依存のローカル確認は明記した範囲に限定し、実行結果は[初期検証](../reports/initial-setup.md)を参照する。

[資料索引](README.md) / [参考資料](references.md) / [用語集](glossary.md)
