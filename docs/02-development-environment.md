# 開発環境

macOSではHomebrewのGo/TinyGo/LLVMを利用できる。以下はユーザーが必要性を確認して実行する導入例であり、初期構築では実行しない。
```bash
brew install go tinygo llvm
brew install wabt
export PATH="$(brew --prefix llvm)/bin:$PATH"
make doctor
```
シェル設定ファイルへ追記する前に一時的なPATHで確認する。Apple clangとHomebrew clangは別物。TinyGo内部LLVMと外部LLVMの版が一致するとは限らず、bitcode互換を試験する必要がある。
`tinygo env`のTINYGOROOTはmachine/runtimeの実装確認先、GOROOTはGo標準ライブラリの位置。手動で標準GoのGOROOTを書換えない。TinyGoが合成するGOROOTはキャッシュであり、編集対象ではない。
VS CodeではGo拡張の言語サーバーが標準Goのmachine未解決を出すことがある。公式IDEガイドに従い、ターゲット用ビルドタグを作業設定に限定する。go.modとビルドタグを用い、通常サンプルと実機コードを分離する。
SWD用OpenOCD/GDB、ホスト用LLDB、エミュレーション用QEMU、Espressif用esptool・Xtensaツールチェーンは任意依存。QEMUにCPUがあっても基板全体を再現するとは限らない。対応版と配線は実機作業前に公式資料で再確認する。

根拠の区分: この章の一般説明は仕様・公式資料に基づく。版依存のローカル確認は明記した範囲に限定し、実行結果は[初期検証](../reports/initial-setup.md)を参照する。

[資料索引](README.md) / [参考資料](references.md) / [用語集](glossary.md)

## 今回のmacOSでのSDK問題

既定MacOSX27.0.sdkでAppleリンカが`arm64e.x1-macos`を解釈できず、標準GoのCGoとClang実行ファイルのリンクが失敗した。コンパイルとIR出力は成功するため、コード生成とシステムライブラリのリンクを分けて判断する。
既存のMacOSX26.5.sdkをプロセスに限定して指定すると両者の実行が成功した。以下のパスは今回の環境の実測例であり、スクリプトやMakefileへ固定しない。

```bash
SDKROOT=/Library/Developer/CommandLineTools/SDKs/MacOSX26.5.sdk go run ./examples/12-cgo
clang -isysroot /Library/Developer/CommandLineTools/SDKs/MacOSX26.5.sdk -O2 benchmarks/c-vs-tinygo/arithmetic.c -o build/c-arithmetic
```

システム全体のSDK設定は変更していない。他環境では利用可能なSDKとリンカの対応を確認する。

## LLVM選択と追加診断

解析用LLVMは、ツール変数の明示パス、LLVM_BIN、TinyGo内部LLVMと同じメジャー版の導入済みHomebrew LLVM、PATH、通常のHomebrew LLVMの順で選ぶ（メジャー版の優先はllvm-*、llc、optのみ）。Clangは従来通りPATHの選択を維持する。LLVM_BINを指定したのに必要なツールがなければ、別の版へ黙って切替えず失敗する。

```bash
make roundtrip TARGET=pico2
make verify-debug TARGET=pico2
# 任意の既存LLVMへ明示固定して比較する
LLVM_BIN="$(brew --prefix llvm@22)/bin" make roundtrip TARGET=pico2
```

roundtripは変換の正常終了を調べ、バイト一致や実行時の同値性までは保証しない。verify-debugは不正なDWARFを検出すれば非ゼロを返す。どちらもallに含めず明示的に実行する。[版比較の実測結果](../reports/compiler/llvm-compatibility.md)を参照。
