# go-vs-tinygo

ビルド時間、容量、起動時間、演算、配列、文字列、確保を独立に比較する。
状態: 測定ハーネスはNOT IMPLEMENTED。ホストと実機は別集計。アルゴリズムの同値性を先に確認し、ウォームアップ後30回以上の生データを残す。

[方法論](../../docs/17-benchmark-methodology.md)、[記録](../../templates/benchmark.md)を参照。

[共通カーネル](../workloads/README.md)を実装済み。各用途の実機タイマーと統計集計ハーネスは未実装。
