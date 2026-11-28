# WebAssembly

WebAssembly（WASM）は検証可能な仮想命令形式で、ネイティブCPUの機械語ではない。命令は主にスタック上の値を操作する。線形メモリ（Linear memory）はバイト列で、tableは間接呼出し等、globalはモジュール状態に使う。
importはホストに要求する機能、exportは外部へ公開する機能。functionの型が境界の契約になる。WATは可読テキスト、WASMはバイナリ。検証成功はホストimportの充足やアプリの正しさを保証しない。
```bash
make build TARGET=wasm
make build TARGET=wasip1
# 実出力パスへ置換する
wasm2wat build/main.wasm -o build/main.wat
wasm-objdump -d build/main.wasm
wasm-objdump -x build/main.wasm
wasm-validate build/main.wasm
```
wasmはJavaScript連携用ランタイム等を必要とし、wasip1はWASI Preview 1のシステムインターフェースを使う。wasip2も一覧にあるがホストとコンポーネント対応は別途調査する。JS側補助ファイルはコンパイラと同じ版のものを利用する。
標準Goとの比較では機能、import、初期メモリ、GC、呼出し方式を揃える。小さい.wasmでもホスト側ランタイムの費用が別に存在する。

根拠の区分: この章の一般説明は仕様・公式資料に基づく。版依存のローカル確認は明記した範囲に限定し、実行結果は[初期検証](../reports/initial-setup.md)を参照する。

[資料索引](README.md) / [参考資料](references.md) / [用語集](glossary.md)
