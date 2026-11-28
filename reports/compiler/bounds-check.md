# 境界チェックの残存・除去・移動

実験日: 2026-11-29。ホストはmacOS 26.6.2 / arm64、Go 1.27.3、TinyGo 0.44.0（内部LLVM 22.1.4）、外部LLVM 22.1.8。OPT=2、GC/scheduler/panicは指定ターゲットの既定値。個々のビルドメタデータは生成物の隣に保存。実行性能の測定や実機実行は行っていない。 対象はPico 2、OPT=0/2を比較。実装は[境界検査](../../experiments/bounds-check/main.go)。

## 目的と実験条件

仮説: 走査範囲から安全性を証明できれば検査は除去され、複数スライスの長さ関係が不明なら検査が残る。添字2、長さ3と4をvolatileロード（標準Goではatomicロード）で取得する。スライスの開始アドレスは既知で、完全に未知の外部入力を模したものではない。
初版は添字と長さを定数で渡しており、関数の引数自体が消えていた。今回は実行時入力へ修正した。noinlineは定数伝播を禁止しない。

```bash
make ir disasm symbols TARGET=pico2 OPT=0 PKG=./experiments/bounds-check
make ir disasm symbols TARGET=pico2 OPT=2 PKG=./experiments/bounds-check
make run PKG=./experiments/bounds-check
```

## 実測結果

TinyGoホスト実行の出力:

```text
3 3 6 6 24 -1
```

出力順はfixed、index、indexed、ranged、paired、pairedChecked。pairedは先頭3要素同士の和24、pairedCheckedは長さ不一致で-1。ホストの実行結果であり、Pico 2の実行結果ではない。

各関数のIR定義にあるruntime.lookupPanicへの**静的な呼出し箇所数**を確認した。モジュール全体の件数や、実行中の検査回数ではない。

| 関数 | O0 | O2 |
|---|---|---|
| fixed | 1 | 1 |
| index | 1 | 1 |
| indexed | 1 | 0 |
| ranged | 1 | 0 |
| paired | 1 | 1 |
| pairedChecked | 1 | 0 |

O2のfixedから抽出した実IR（抜粋、行番号メタデータを含む）:

```llvm
  %0 = icmp ugt i32 %i, 3, !dbg !16827
  tail call fastcc void @runtime.lookupPanic(), !dbg !16827
```

## 考察

- fixedは添字が4未満かを検査する。unsigned比較は負のintも範囲外として扱える。固定長配列でも未知の添字には検査が必要。
- indexは添字と動的なスライス長を比較する。
- indexed/rangedはループ条件がアクセス範囲を保証し、この関数内のpanic呼出しがO2でなくなった。rangeだけが特別に安全という結論ではない。
- pairedではaの長さだけでbを走査できる保証がない。ただしO2は検査をlookup.next.preheaderへ移し、非空ループの前でb.len > a.len-1を確認していた。ループ内に検査が見えなくても、検査自体がなくなったとは限らない。
- pairedCheckedは長さ一致を入口で確認し、両配列の要素アクセスに対するpanic呼出しがO2でなくなった。代わりに入口の比較と不一致時のreturnが存在する。

## 制約と次の観察

mainでスライスを生成する際のチェックは別に残る。関数全体からpanicが見つからないことをプログラム全体の検査ゼロと解釈しない。Pico 2での時間、panic時の実機挙動、負の添字の実行は未測定。volatile値を変更して不正入力にすると意図的なpanicになり得る。

次は同じ長さ関係を入口で確認する場合と、バッファ長が毎回変わる場合を対照にする。DWARF検査の未解決を待たずにIRと最終命令の比較を続けられる。

[資料](../../docs/10-language-features.md) / [学習結果一覧](learning-findings.md) / [保留課題](../open-issues.md)
