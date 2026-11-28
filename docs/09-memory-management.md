# メモリ管理

Flashはプログラムや定数、SRAMは変更可能なデータ・スタック・ヒープに使う。スタックは呼出しに応じた領域、ヒープは寿命の異なる動的オブジェクトの領域。静的配置は上限を把握しやすいが常駐量を増やす。
アラインメント（Alignment）は配置境界、パディング（Padding）はそのための隙間。構造体のフィールド順を変えるとサイズが変わることがある。`unsafe.Sizeof/Alignof/Offsetof`で対象ごとに確認する。
```go
// 説明用。配置は構文だけで断定できない。
var buffer [1024]byte
func work() {
    dynamic := make([]byte, 1024)
    var storage [1024]byte
    view := storage[:]
    _, _ = dynamic, view
}
```
グローバルbuffer、局所配列storage、makeの結果は寿命・脱出・最適化により配置や消失が変わる。スライスは配列そのものではなくポインタ・長さ・容量を持つビュー。
GCはroot（グローバル、スタック等）から到達可能性を調べる。不要な参照を保持すると回収されず、回収方式によって断片化や停止時間も異なる。GC noneで確保が検出されるか、安全に運用できるかは別問題。
```bash
make allocs PKG=./examples/10-heap
make build GC=none PKG=./examples/02-arithmetic
```
固定長バッファ、リングバッファ、プール、オブジェクト再利用は上限管理に有効だが、境界・所有者・同時アクセスを設計する。ゼロアロケーションは測定範囲と入力を示して主張する。スタックオーバーフローはGCで防げない。

根拠の区分: この章の一般説明は仕様・公式資料に基づく。版依存のローカル確認は明記した範囲に限定し、実行結果は[初期検証](../reports/initial-setup.md)を参照する。

[資料索引](README.md) / [参考資料](references.md) / [用語集](glossary.md)
