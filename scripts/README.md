# scripts



[ルート](../README.md) / [資料索引](../docs/README.md)

Bash 3.2対応。doctor.shは必須Go/TinyGoと任意ツールを区別し、自動導入しない。build.shは失敗コード・時間・コマンドを保存。disassemble.shは形式を判定。compare-opt.shは全条件を試し一件でも失敗すれば非ゼロ。collect-metrics.shはファイル容量とメモリ使用量を区別する。全エントリは--helpを持つ。

## LLVMツール選択

common.shは明示パスとLLVM_BINを優先し、導入済みの同じメジャー版を通常PATHより先に探す。Clangと任意のカスタム名は従来通り解決する。詳細は[環境資料](../docs/02-development-environment.md#llvm選択と追加診断)。`scripts/test-tool-resolution.sh`は実際のインストール状況に依存せず、版選択・明示指定・エラー伝播を検証する。
