# 言語機能と生成コード

整数の幅と符号は拡張・切詰め・複数命令化へ影響する。float32/64はFPU機能とABIに依存する。配列は値、スライスはビュー、文字列はUTF-8バイト列であり、rune反復はデコードを含む。

| 機能 | 観察点 | サンプル |
|---|---|---|
| 整数・ビット・分岐 | 定数除算、shift、switch、ループ | [整数](../examples/02-arithmetic/README.md)、[分岐](../examples/04-control-flow/README.md) |
| 配列・スライス | 境界検査、range、コピー | [配列](../examples/05-arrays/README.md) |
| 構造体・ポインタ | padding、値渡し、間接参照 | [構造体](../examples/06-structs/README.md) |
| interface | 動的dispatchと型アサーション、型switch | [interface](../examples/08-interfaces/README.md) |
| generics | 型ごとの特殊化とシンボル | [generics](../examples/09-generics/README.md) |
| closure・make | captureと脱出、ヒープ量 | [heap](../examples/10-heap/README.md) |
| goroutine・channel | スタック、同期、select | [並行処理](../examples/11-goroutines/README.md) |

mapは実装と負荷率によるメモリ費用、deferは後処理管理、再帰は最大深さとスタックを調べる。最適化でinterface呼出しが静的化される場合がある。genericsの標準GoとTinyGoの実装が同じとは仮定しない。未掲載機能の網羅サンプルは今後の拡張対象。

根拠の区分: この章の一般説明は仕様・公式資料に基づく。版依存のローカル確認は明記した範囲に限定し、実行結果は[初期検証](../reports/initial-setup.md)を参照する。

[資料索引](README.md) / [参考資料](references.md) / [用語集](glossary.md)
