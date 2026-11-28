# ビルドオプション

0.44.0のローカルhelpで以下の値を確認した。ただし列挙される値が全ターゲットで使えることは意味しない。

| フラグ | 値・意味 |
|---|---|
| -target | ボード名またはJSON定義 |
| -opt | 0 / 1 / 2 / s / z。速度と容量の最適化方針 |
| -gc | none / leaking / conservative / custom / precise / boehm |
| -scheduler | none / tasks / cores / threads / asyncify |
| -panic | print / trap |
| -size | none / short / full / html |
| -print-allocs | 関数名に対する正規表現 |
| -no-debug | デバッグ情報除去 |
| -serial | none / uart / usb / rtt |
| -tags | 空白区切りの追加タグ |
| -ldflags | Go link互換の指定。任意のネイティブリンカフラグと同一ではない |
| -stack-size | コンパイル時不明なgoroutineのスタック量 |

O0でも処理系に必要な変換は残る。O1/O2は段階的な速度最適化、s/zは容量重視だが、どの設定が最小・最速かは測る。インライン化で関数境界が消え、デバッグで変数が見えなくなることがある。`-no-debug`は最適化レベルと独立。
GC noneは割当てが不要な設計と対にして試す。leakingは回収しないため長時間運用のメモリ上限を証明できない。scheduler noneは並行処理を無効にするだけであらゆるランタイム費用を消すわけではない。

根拠の区分: この章の一般説明は仕様・公式資料に基づく。版依存のローカル確認は明記した範囲に限定し、実行結果は[初期検証](../reports/initial-setup.md)を参照する。

[資料索引](README.md) / [参考資料](references.md) / [用語集](glossary.md)
